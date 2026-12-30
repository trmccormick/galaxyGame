require 'rails_helper'
require 'tempfile'
require 'tmpdir'
require 'rake'

# Focused spec for missions_v2:demonstrator rake failure reporting.
# Covers three outcomes: exception during execution, zero tasks, success count.
RSpec.describe 'missions_v2:demonstrator rake failure reporting' do
  # ---- fixture helpers (minimal valid JSON so File.exist? + JSON.parse succeed) ----

  def minimal_manifest
    {
      'manifest_id' => 'test_manifest',
      'required_hardware' => [{ 'name' => 'Test Panel', 'id' => 'test_panel', 'count' => 1 }],
      'installed_units' => [],
      'craft' => { 'id' => 'heavy_lander_mk1', 'name' => 'Test HLT' }
    }
  end

  def minimal_profile
    {
      'mission_id' => 'test_mission',
      'profile_id' => 'test_profile',
      'organization' => 'TestOrg',
      'start_location' => { 'site' => 'Test Site', 'coordinates' => { 'lat' => 0.0, 'lon' => 0.0 } }
    }
  end

  # ---- example-scoped temp paths and fixtures ----

  let(:tmp_manifests_path) do
    dir = Dir.mktmpdir('manifests')
    path = Pathname(dir)
    File.write(path.join('hlt_prototype_manifest_v2.json'), minimal_manifest.to_json)
    path
  end

  let(:tmp_profiles_path) do
    dir = Dir.mktmpdir('profiles')
    path = Pathname(dir)
    File.write(path.join('hlt_prototype_demonstration_profile_v2.json'), minimal_profile.to_json)
    path
  end

  # ---- engine double (plain double, never partial stub of V2) ----

  let(:engine_double) { double('TaskExecutionEngineV2') }

  # ---- transaction boundary for rollback protection ----
  # Note: pre_counts must be evaluated fresh before each example, not as a lazy let
  # (lazy eval would read counts after the rake runs)

  # ---- load rake task once (only this file, not all tasks) ----

  before do
    Rake::Task.clear

    # Load ONLY the one file we care about
    load Rails.root.join("lib/tasks/missions_v2_demonstrator.rake")

    # The task depends on :environment; define a no-op so Rake does not
    # try to re-boot the whole environment (which would load every rake file again)
    Rake::Task.define_task(:environment)

    allow(::AIManager::TaskExecutionEngineV2).to receive(:new).and_return(engine_double)
  end

  after do
    # Re-enable the Rake task for the next example and other specs
    Rake::Task['missions_v2:demonstrator'].reenable
    
    FileUtils.rm_rf(tmp_manifests_path) if defined?(tmp_manifests_path) && tmp_manifests_path.is_a?(Pathname)
    FileUtils.rm_rf(tmp_profiles_path) if defined?(tmp_profiles_path) && tmp_profiles_path.is_a?(Pathname)
  end

  # ---- Example 1: Exception on first call ----

  it 'exits 1 with class/message/backtrace when engine raises on first call' do
    allow(engine_double).to receive(:send).with(:execute_next_task) { raise StandardError, 'V2 lacks execute_next_task' }

    # Stub path constants to temp fixtures
    stub_const('GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH', tmp_manifests_path)
    stub_const('GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH', tmp_profiles_path)

    # Mock celestial bodies with required attributes
    earth_double = double('earth', identifier: 'EARTH-01', name: 'Earth')
    luna_double = double('luna', identifier: 'LUNA-01', name: 'Luna')
    location_double = double('location', name: 'Marius Hills', coordinates: "14.1°N 56.8°W")
    org_double = double('organization', name: 'AstroLift', identifier: 'ASTROLIFT')
    inventory_double = double('inventory')
    items_collection_double = double('items_collection')
    allow(items_collection_double).to receive(:create!).and_return(double('item'))
    allow(inventory_double).to receive(:items).and_return(items_collection_double)
    allow(items_collection_double).to receive(:each)
    allow(items_collection_double).to receive(:count).and_return(0)
    allow(items_collection_double).to receive_message_chain(:order, :limit).and_return([])
    settlement_double = double('settlement', name: 'Base Alpha')
    allow(settlement_double).to receive(:inventory).and_return(inventory_double)
    allow(settlement_double).to receive(:create_inventory!)
    allow(settlement_double).to receive(:owner).and_return(org_double)
    allow(settlement_double).to receive(:location).and_return(location_double)
    
    lander_double = double('lander', identifier: 'LANDER-01', name: 'Transport Alpha')
    allow(lander_double).to receive(:inventory).and_return(inventory_double)
    allow(lander_double).to receive(:create_inventory!)
    allow(lander_double).to receive(:update!)
    allow(lander_double).to receive(:deployed).and_return(true)
    unit_double = double('unit', identifier: 'UNIT-001')

    allow(::CelestialBodies::CelestialBody).to receive(:find_or_create_by!).and_return(earth_double, luna_double)
    allow(::Location::CelestialLocation).to receive(:find_or_create_by!).and_return(location_double)
    allow(::Organizations::BaseOrganization).to receive(:find_or_create_by!).and_return(org_double)
    allow(::Settlement::BaseSettlement).to receive(:find_or_create_by!).and_return(settlement_double)
    allow(::Craft::Transport::HeavyLander).to receive(:create!).and_return(lander_double)
    allow(::Units::BaseUnit).to receive(:create!).and_return(unit_double)
    allow(::Lookup::CraftLookupService).to receive(:new).and_return(double(find_craft: {}))
    allow(::Lookup::UnitLookupService).to receive(:new).and_return(double(find_unit: {}))

    # Capture stdout/stderr with StringIO
    captured_stdout = StringIO.new
    captured_stderr = StringIO.new
    old_stdout = $stdout
    old_stderr = $stderr
    
    # Pre-evaluate counts BEFORE invocation
    pre_counts = {
      celestial_body: ::CelestialBodies::CelestialBody.count,
      celestial_location: ::Location::CelestialLocation.count,
      base_organization: ::Organizations::BaseOrganization.count,
      base_settlement: ::Settlement::BaseSettlement.count,
      heavy_lander: ::Craft::Transport::HeavyLander.count,
      base_unit: ::Units::BaseUnit.count
    }

    retained = nil
    begin
      ActiveRecord::Base.transaction(requires_new: true) do
        begin
          $stdout = captured_stdout
          $stderr = captured_stderr
          Rake::Task['missions_v2:demonstrator'].invoke
        rescue SystemExit => e
          retained = e
          raise ActiveRecord::Rollback
        end
      end
    ensure
      $stdout = old_stdout
      $stderr = old_stderr
    end

    expect(retained).to be_a(SystemExit)
    expect(retained.status).to eq(1)
    expect(captured_stderr.string).to include('StandardError')
    expect(captured_stderr.string).to include('V2 lacks execute_next_task')
    expect(captured_stderr.string).to match(/missions_v2_demonstrator_rake_spec\.rb/)
    expect(captured_stdout.string).not_to include('Demonstrator Mission Complete')
    expect(captured_stdout.string).not_to match(/Executed \d+ tasks/)

    # Verify no persisted writes survived rollback
    expect(::CelestialBodies::CelestialBody.count).to eq(pre_counts[:celestial_body])
    expect(::Location::CelestialLocation.count).to eq(pre_counts[:celestial_location])
    expect(::Organizations::BaseOrganization.count).to eq(pre_counts[:base_organization])
    expect(::Settlement::BaseSettlement.count).to eq(pre_counts[:base_settlement])
    expect(::Craft::Transport::HeavyLander.count).to eq(pre_counts[:heavy_lander])
    expect(::Units::BaseUnit.count).to eq(pre_counts[:base_unit])
  end

  # ---- Exception after one successful task ----

  it 'exits 1 with class/message/backtrace when engine raises after one successful task' do
    calls = 0
    allow(engine_double).to receive(:send).with(:execute_next_task) do
      calls += 1
      raise StandardError, 'V2 lacks execute_next_task' if calls > 1

      true
    end

    # Stub path constants to temp fixtures
    stub_const('GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH', tmp_manifests_path)
    stub_const('GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH', tmp_profiles_path)

    # Mock celestial bodies with required attributes
    earth_double = double('earth', identifier: 'EARTH-01', name: 'Earth')
    luna_double = double('luna', identifier: 'LUNA-01', name: 'Luna')
    location_double = double('location', name: 'Marius Hills', coordinates: "14.1°N 56.8°W")
    org_double = double('organization', name: 'AstroLift', identifier: 'ASTROLIFT')
    inventory_double = double('inventory')
    items_collection_double = double('items_collection')
    allow(items_collection_double).to receive(:create!).and_return(double('item'))
    allow(inventory_double).to receive(:items).and_return(items_collection_double)
    allow(items_collection_double).to receive(:each)
    allow(items_collection_double).to receive(:count).and_return(0)
    allow(items_collection_double).to receive_message_chain(:order, :limit).and_return([])
    settlement_double = double('settlement', name: 'Base Alpha')
    allow(settlement_double).to receive(:inventory).and_return(inventory_double)
    allow(settlement_double).to receive(:create_inventory!)
    allow(settlement_double).to receive(:owner).and_return(org_double)
    allow(settlement_double).to receive(:location).and_return(location_double)
    
    lander_double = double('lander', identifier: 'LANDER-01', name: 'Transport Alpha')
    allow(lander_double).to receive(:inventory).and_return(inventory_double)
    allow(lander_double).to receive(:create_inventory!)
    allow(lander_double).to receive(:update!)
    allow(lander_double).to receive(:deployed).and_return(true)
    unit_double = double('unit', identifier: 'UNIT-001')

    allow(::CelestialBodies::CelestialBody).to receive(:find_or_create_by!).and_return(earth_double, luna_double)
    allow(::Location::CelestialLocation).to receive(:find_or_create_by!).and_return(location_double)
    allow(::Organizations::BaseOrganization).to receive(:find_or_create_by!).and_return(org_double)
    allow(::Settlement::BaseSettlement).to receive(:find_or_create_by!).and_return(settlement_double)
    allow(::Craft::Transport::HeavyLander).to receive(:create!).and_return(lander_double)
    allow(::Units::BaseUnit).to receive(:create!).and_return(unit_double)
    allow(::Lookup::CraftLookupService).to receive(:new).and_return(double(find_craft: {}))
    allow(::Lookup::UnitLookupService).to receive(:new).and_return(double(find_unit: {}))

    # Capture stdout/stderr with StringIO
    captured_stdout = StringIO.new
    captured_stderr = StringIO.new
    old_stdout = $stdout
    old_stderr = $stderr
    
    # Pre-evaluate counts BEFORE invocation
    pre_counts = {
      celestial_body: ::CelestialBodies::CelestialBody.count,
      celestial_location: ::Location::CelestialLocation.count,
      base_organization: ::Organizations::BaseOrganization.count,
      base_settlement: ::Settlement::BaseSettlement.count,
      heavy_lander: ::Craft::Transport::HeavyLander.count,
      base_unit: ::Units::BaseUnit.count
    }

    retained = nil
    begin
      ActiveRecord::Base.transaction(requires_new: true) do
        begin
          $stdout = captured_stdout
          $stderr = captured_stderr
          Rake::Task['missions_v2:demonstrator'].invoke
        rescue SystemExit => e
          retained = e
          raise ActiveRecord::Rollback
        end
      end
    ensure
      $stdout = old_stdout
      $stderr = old_stderr
    end

    expect(retained).to be_a(SystemExit)
    expect(retained.status).to eq(1)
    expect(captured_stderr.string).to include('StandardError')
    expect(captured_stderr.string).to include('V2 lacks execute_next_task')
    expect(captured_stderr.string).to match(/missions_v2_demonstrator_rake_spec\.rb/)
    expect(captured_stdout.string).not_to include('Demonstrator Mission Complete')
    expect(captured_stdout.string).not_to match(/Executed \d+ tasks/)

    # Verify no persisted writes survived rollback
    expect(::CelestialBodies::CelestialBody.count).to eq(pre_counts[:celestial_body])
    expect(::Location::CelestialLocation.count).to eq(pre_counts[:celestial_location])
    expect(::Organizations::BaseOrganization.count).to eq(pre_counts[:base_organization])
    expect(::Settlement::BaseSettlement.count).to eq(pre_counts[:base_settlement])
    expect(::Craft::Transport::HeavyLander.count).to eq(pre_counts[:heavy_lander])
    expect(::Units::BaseUnit.count).to eq(pre_counts[:base_unit])
  end

  # ---- Example 2: Zero tasks (first call returns false) ----

  it 'exits 1 with "No tasks executed." when engine returns false on first call' do
    allow(engine_double).to receive(:send).with(:execute_next_task).and_return(false)

    stub_const('GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH', tmp_manifests_path)
    stub_const('GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH', tmp_profiles_path)

    # Mock celestial bodies with required attributes
    earth_double = double('earth', identifier: 'EARTH-01', name: 'Earth')
    luna_double = double('luna', identifier: 'LUNA-01', name: 'Luna')
    location_double = double('location', name: 'Marius Hills', coordinates: "14.1°N 56.8°W")
    org_double = double('organization', name: 'AstroLift', identifier: 'ASTROLIFT')
    inventory_double = double('inventory')
    items_collection_double = double('items_collection')
    allow(items_collection_double).to receive(:create!).and_return(double('item'))
    allow(inventory_double).to receive(:items).and_return(items_collection_double)
    allow(items_collection_double).to receive(:each)
    allow(items_collection_double).to receive(:count).and_return(0)
    allow(items_collection_double).to receive_message_chain(:order, :limit).and_return([])
    settlement_double = double('settlement', name: 'Base Alpha')
    allow(settlement_double).to receive(:inventory).and_return(inventory_double)
    allow(settlement_double).to receive(:create_inventory!)
    allow(settlement_double).to receive(:owner).and_return(org_double)
    allow(settlement_double).to receive(:location).and_return(location_double)
    
    lander_double = double('lander', identifier: 'LANDER-01', name: 'Transport Alpha')
    allow(lander_double).to receive(:inventory).and_return(inventory_double)
    allow(lander_double).to receive(:create_inventory!)
    allow(lander_double).to receive(:update!)
    allow(lander_double).to receive(:deployed).and_return(true)
    unit_double = double('unit', identifier: 'UNIT-001')

    allow(::CelestialBodies::CelestialBody).to receive(:find_or_create_by!).and_return(earth_double, luna_double)
    allow(::Location::CelestialLocation).to receive(:find_or_create_by!).and_return(location_double)
    allow(::Organizations::BaseOrganization).to receive(:find_or_create_by!).and_return(org_double)
    allow(::Settlement::BaseSettlement).to receive(:find_or_create_by!).and_return(settlement_double)
    allow(::Craft::Transport::HeavyLander).to receive(:create!).and_return(lander_double)
    allow(::Units::BaseUnit).to receive(:create!).and_return(unit_double)
    allow(::Lookup::CraftLookupService).to receive(:new).and_return(double(find_craft: {}))
    allow(::Lookup::UnitLookupService).to receive(:new).and_return(double(find_unit: {}))

    captured_stdout = StringIO.new
    captured_stderr = StringIO.new
    old_stdout = $stdout
    old_stderr = $stderr
    
    # Pre-evaluate counts BEFORE invocation
    pre_counts = {
      celestial_body: ::CelestialBodies::CelestialBody.count,
      celestial_location: ::Location::CelestialLocation.count,
      base_organization: ::Organizations::BaseOrganization.count,
      base_settlement: ::Settlement::BaseSettlement.count,
      heavy_lander: ::Craft::Transport::HeavyLander.count,
      base_unit: ::Units::BaseUnit.count
    }

    retained = nil
    begin
      ActiveRecord::Base.transaction(requires_new: true) do
        begin
          $stdout = captured_stdout
          $stderr = captured_stderr
          Rake::Task['missions_v2:demonstrator'].invoke
        rescue SystemExit => e
          retained = e
          raise ActiveRecord::Rollback
        end
      end
    ensure
      $stdout = old_stdout
      $stderr = old_stderr
    end

    expect(retained).to be_a(SystemExit)
    expect(retained.status).to eq(1)
    expect(captured_stderr.string).to include('No tasks executed.')
    expect(captured_stdout.string).not_to include('Demonstrator Mission Complete')
    expect(captured_stdout.string).not_to match(/Executed \d+ tasks/)

    expect(::CelestialBodies::CelestialBody.count).to eq(pre_counts[:celestial_body])
    expect(::Location::CelestialLocation.count).to eq(pre_counts[:celestial_location])
    expect(::Organizations::BaseOrganization.count).to eq(pre_counts[:base_organization])
    expect(::Settlement::BaseSettlement.count).to eq(pre_counts[:base_settlement])
    expect(::Craft::Transport::HeavyLander.count).to eq(pre_counts[:heavy_lander])
    expect(::Units::BaseUnit.count).to eq(pre_counts[:base_unit])
  end

  # ---- Example 3: Success path (two tasks) ----

  it 'exits 0 with success banner and task count when tasks execute' do
    allow(engine_double).to receive(:send).with(:execute_next_task).and_return(true, true, false)

    stub_const('GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH', tmp_manifests_path)
    stub_const('GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH', tmp_profiles_path)

    # Mock celestial bodies with required attributes
    earth_double = double('earth', identifier: 'EARTH-01', name: 'Earth')
    luna_double = double('luna', identifier: 'LUNA-01', name: 'Luna')
    location_double = double('location', name: 'Marius Hills', coordinates: "14.1°N 56.8°W")
    org_double = double('organization', name: 'AstroLift', identifier: 'ASTROLIFT')
    inventory_double = double('inventory')
    items_collection_double = double('items_collection')
    allow(items_collection_double).to receive(:create!).and_return(double('item'))
    allow(inventory_double).to receive(:items).and_return(items_collection_double)
    allow(items_collection_double).to receive(:each)
    allow(items_collection_double).to receive(:count).and_return(0)
    allow(items_collection_double).to receive_message_chain(:order, :limit).and_return([])
    settlement_double = double('settlement', name: 'Base Alpha')
    allow(settlement_double).to receive(:inventory).and_return(inventory_double)
    allow(settlement_double).to receive(:create_inventory!)
    allow(settlement_double).to receive(:owner).and_return(org_double)
    allow(settlement_double).to receive(:location).and_return(location_double)
    
    lander_double = double('lander', identifier: 'LANDER-01', name: 'Transport Alpha')
    allow(lander_double).to receive(:inventory).and_return(inventory_double)
    allow(lander_double).to receive(:create_inventory!)
    allow(lander_double).to receive(:update!)
    allow(lander_double).to receive(:deployed).and_return(true)
    unit_double = double('unit', identifier: 'UNIT-001')

    allow(::CelestialBodies::CelestialBody).to receive(:find_or_create_by!).and_return(earth_double, luna_double)
    allow(::Location::CelestialLocation).to receive(:find_or_create_by!).and_return(location_double)
    allow(::Organizations::BaseOrganization).to receive(:find_or_create_by!).and_return(org_double)
    allow(::Settlement::BaseSettlement).to receive(:find_or_create_by!).and_return(settlement_double)
    allow(::Craft::Transport::HeavyLander).to receive(:create!).and_return(lander_double)
    allow(::Units::BaseUnit).to receive(:create!).and_return(unit_double)
    allow(::Lookup::CraftLookupService).to receive(:new).and_return(double(find_craft: {}))
    allow(::Lookup::UnitLookupService).to receive(:new).and_return(double(find_unit: {}))

    captured_stdout = StringIO.new
    captured_stderr = StringIO.new
    old_stdout = $stdout
    old_stderr = $stderr
    
    # Pre-evaluate counts BEFORE invocation
    pre_counts = {
      celestial_body: ::CelestialBodies::CelestialBody.count,
      celestial_location: ::Location::CelestialLocation.count,
      base_organization: ::Organizations::BaseOrganization.count,
      base_settlement: ::Settlement::BaseSettlement.count,
      heavy_lander: ::Craft::Transport::HeavyLander.count,
      base_unit: ::Units::BaseUnit.count
    }

    no_exit = true
    begin
      $stdout = captured_stdout
      $stderr = captured_stderr
      Rake::Task['missions_v2:demonstrator'].invoke
    rescue SystemExit
      no_exit = false
    ensure
      $stdout = old_stdout
      $stderr = old_stderr
    end

    expect(no_exit).to be true
    expect(captured_stdout.string).to include('Demonstrator Mission Complete')
    expect(captured_stdout.string).to include('Executed 2 tasks')

    # This is a test-double simulation only; it does not verify an EngineV2 execution API.
    # The double returns true/false without any real mission work.

    expect(::CelestialBodies::CelestialBody.count).to eq(pre_counts[:celestial_body])
    expect(::Location::CelestialLocation.count).to eq(pre_counts[:celestial_location])
    expect(::Organizations::BaseOrganization.count).to eq(pre_counts[:base_organization])
    expect(::Settlement::BaseSettlement.count).to eq(pre_counts[:base_settlement])
    expect(::Craft::Transport::HeavyLander.count).to eq(pre_counts[:heavy_lander])
    expect(::Units::BaseUnit.count).to eq(pre_counts[:base_unit])
  end
end
