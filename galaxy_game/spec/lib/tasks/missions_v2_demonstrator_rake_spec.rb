require 'rails_helper'
require 'tempfile'
require 'tmpdir'

# Focused spec for missions_v2:demonstrator rake failure reporting.
# Covers three outcomes: exception during execution, zero tasks, success count.
RSpec.describe 'missions_v2:demonstrator rake failure reporting' do
  # Stub the broken require at the TOP of the describe block so it runs before
  # any Rails initialization or rake loading. This isolates pre-existing Zeitwerk
  # breakage in generic_base_build.rake.
  before(:all) do
    allow(Kernel).to receive(:require).and_call_original
    allow(Kernel).to receive(:require)
      .with('ai_manager/autonomous_construction_manager')
      .and_return(true)
  end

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

  let(:pre_counts) do
    {
      celestial_body: ::CelestialBody.count,
      celestial_location: ::Location::CelestialLocation.count,
      base_organization: ::Organizations::BaseOrganization.count,
      base_settlement: ::Settlement::BaseSettlement.count,
      heavy_lander: ::Craft::Transport::HeavyLander.count,
      base_unit: ::Units::BaseUnit.count
    }
  end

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
    FileUtils.rm_rf(tmp_manifests_path) if defined?(tmp_manifests_path) && tmp_manifests_path.is_a?(Pathname)
    FileUtils.rm_rf(tmp_profiles_path) if defined?(tmp_profiles_path) && tmp_profiles_path.is_a?(Pathname)
  end

  # ---- Example 1: Exception on first call ----

  it 'exits 1 with class/message/backtrace when engine raises on first call' do
    allow(engine_double).to receive(:send).with(:execute_next_task).and_raise(StandardError, 'V2 lacks execute_next_task')

    # Stub path constants to temp fixtures
    stub_const('GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH', tmp_manifests_path)
    stub_const('GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH', tmp_profiles_path)

    # Double all setup collaborators that can write persisted records
    allow(::CelestialBody).to receive(:find_or_create_by!)
    allow(::Location::CelestialLocation).to receive(:find_or_create_by!)
    allow(::Organizations::BaseOrganization).to receive(:find_or_create_by!)
    allow(::Settlement::BaseSettlement).to receive(:find_or_create_by!)
    allow(::Craft::Transport::HeavyLander).to receive(:create!)
    allow(::Units::BaseUnit).to receive(:create!)
    allow(::Lookup::CraftLookupService).to receive(:new).and_return(double(find_craft: {}))
    allow(::Lookup::UnitLookupService).to receive(:new).and_return(double(find_unit: {}))

    captured_stdout = StringIO.new
    captured_stderr = StringIO.new

    retained = nil
    ActiveRecord::Base.transaction(requires_new: true) do
      begin
        capture(:stdout, captured_stdout) do
          capture(:stderr, captured_stderr) do
            Rake::Task['missions_v2:demonstrator'].invoke
          end
        end
      rescue SystemExit => e
        retained = e
        raise ActiveRecord::Rollback
      end
    end

    expect(retained).to be_a(SystemExit)
    expect(retained.status).to eq(1)
    expect(captured_stderr.string).to include('StandardError')
    expect(captured_stderr.string).to include('V2 lacks execute_next_task')
    expect(captured_stderr.string).to match(/missions_v2_demonstrator\.rake/)
    expect(captured_stderr.string).not_to include('Demonstrator Mission Complete')
    expect(captured_stderr.string).not_to include('Executed .* tasks')

    # Verify no persisted writes survived rollback
    expect(::CelestialBody.count).to eq(pre_counts[:celestial_body])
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

    allow(::CelestialBody).to receive(:find_or_create_by!)
    allow(::Location::CelestialLocation).to receive(:find_or_create_by!)
    allow(::Organizations::BaseOrganization).to receive(:find_or_create_by!)
    allow(::Settlement::BaseSettlement).to receive(:find_or_create_by!)
    allow(::Craft::Transport::HeavyLander).to receive(:create!)
    allow(::Units::BaseUnit).to receive(:create!)
    allow(::Lookup::CraftLookupService).to receive(:new).and_return(double(find_craft: {}))
    allow(::Lookup::UnitLookupService).to receive(:new).and_return(double(find_unit: {}))

    captured_stdout = StringIO.new
    captured_stderr = StringIO.new

    retained = nil
    ActiveRecord::Base.transaction(requires_new: true) do
      begin
        capture(:stdout, captured_stdout) do
          capture(:stderr, captured_stderr) do
            Rake::Task['missions_v2:demonstrator'].invoke
          end
        end
      rescue SystemExit => e
        retained = e
        raise ActiveRecord::Rollback
      end
    end

    expect(retained).to be_a(SystemExit)
    expect(retained.status).to eq(1)
    expect(captured_stderr.string).to include('No tasks executed.')
    expect(captured_stderr.string).not_to include('Demonstrator Mission Complete')
    expect(captured_stderr.string).not_to match(/Executed \d+ tasks/)

    expect(::CelestialBody.count).to eq(pre_counts[:celestial_body])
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

    allow(::CelestialBody).to receive(:find_or_create_by!)
    allow(::Location::CelestialLocation).to receive(:find_or_create_by!)
    allow(::Organizations::BaseOrganization).to receive(:find_or_create_by!)
    allow(::Settlement::BaseSettlement).to receive(:find_or_create_by!)
    allow(::Craft::Transport::HeavyLander).to receive(:create!)
    allow(::Units::BaseUnit).to receive(:create!)
    allow(::Lookup::CraftLookupService).to receive(:new).and_return(double(find_craft: {}))
    allow(::Lookup::UnitLookupService).to receive(:new).and_return(double(find_unit: {}))

    captured_stdout = StringIO.new
    captured_stderr = StringIO.new

    no_exit = true
    begin
      capture(:stdout, captured_stdout) do
        capture(:stderr, captured_stderr) do
          Rake::Task['missions_v2:demonstrator'].invoke
        end
      end
    rescue SystemExit
      no_exit = false
    end

    expect(no_exit).to be true
    expect(captured_stdout.string).to include('Demonstrator Mission Complete')
    expect(captured_stdout.string).to include('2 tasks executed')

    # This is a test-double simulation only; it does not verify an EngineV2 execution API.
    # The double returns true/false without any real mission work.

    expect(::CelestialBody.count).to eq(pre_counts[:celestial_body])
    expect(::Location::CelestialLocation.count).to eq(pre_counts[:celestial_location])
    expect(::Organizations::BaseOrganization.count).to eq(pre_counts[:base_organization])
    expect(::Settlement::BaseSettlement.count).to eq(pre_counts[:base_settlement])
    expect(::Craft::Transport::HeavyLander.count).to eq(pre_counts[:heavy_lander])
    expect(::Units::BaseUnit.count).to eq(pre_counts[:base_unit])
  end
end
