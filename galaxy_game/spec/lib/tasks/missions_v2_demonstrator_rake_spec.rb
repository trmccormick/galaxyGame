require 'rails_helper'
require 'tmpdir'
require 'rake'

# Focused spec for missions_v2:demonstrator rake failure reporting.
# Covers: exception on first call, exception after one task, zero tasks, success count.
# The engine is a test double: this does not verify a real EngineV2 execution API.
RSpec.describe 'missions_v2:demonstrator rake failure reporting' do
  # ---- temporary fixtures (never local data/) ----

  let(:manifest) do
    {
      'manifest_id' => 'test_manifest',
      'cargo' => { 'inventory' => [{ 'id' => 'test_panel', 'count' => 1 }] },
      'installed_units' => [],
      'craft' => { 'id' => 'heavy_lander_mk1', 'name' => 'Test HLT' }
    }
  end

  let(:profile) do
    {
      'profile_id' => 'test_profile',
      'start_location' => { 'site' => 'Test Site', 'coordinates' => { 'lat' => 0.0, 'lon' => 0.0 } }
    }
  end

  let(:manifests_path) { Pathname(Dir.mktmpdir('manifests')) }
  let(:profiles_path) { Pathname(Dir.mktmpdir('profiles')) }

  let(:engine_double) { double('TaskExecutionEngineV2') }

  # Models the Rake setup could write to if a double were missed
  let(:written_models) do
    [
      ::CelestialBodies::CelestialBody, ::Location::CelestialLocation,
      ::Organizations::BaseOrganization, ::Settlement::BaseSettlement,
      ::Craft::BaseCraft, ::Units::BaseUnit, ::Modules::BaseModule,
      ::Inventory, ::Item,
      ::Financial::Account, ::Financial::Transaction, ::Financial::LedgerEntry
    ]
  end

  before do
    Rake::Task.clear
    load Rails.root.join('lib/tasks/missions_v2_demonstrator.rake')
    # No-op :environment so Rake does not re-boot and load every rake file
    Rake::Task.define_task(:environment)

    File.write(manifests_path.join('hlt_prototype_manifest_v2.json'), manifest.to_json)
    File.write(profiles_path.join('hlt_prototype_demonstration_profile_v2.json'), profile.to_json)
    stub_const('GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH', manifests_path)
    stub_const('GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH', profiles_path)

    allow(::AIManager::TaskExecutionEngineV2).to receive(:new).and_return(engine_double)
    stub_setup_collaborators
  end

  after do
    Rake::Task['missions_v2:demonstrator'].reenable
    FileUtils.rm_rf(manifests_path)
    FileUtils.rm_rf(profiles_path)
  end

  # Every persistence-capable collaborator in the Rake setup is a double
  def stub_setup_collaborators
    stub_seeded_records
    stub_locations
    stub_craft_and_cargo
    stub_satellite
  end

  def stub_seeded_records
    cape = double('cape location', name: 'Cape Canaveral', celestial_body: nil)
    allow(::Location::CelestialLocation).to receive(:find_by).and_return(cape)
    allow(::Settlement::BaseSettlement).to receive(:find_by)
      .and_return(double('cape settlement', name: 'Cape Canaveral Spaceport'))

    organization = double('organization', name: 'Test Org', is_npc?: true)
    allow(::Organizations::BaseOrganization).to receive(:find_by).and_return(organization)
    allow(::Financial::Currency).to receive(:find_by).and_return(double('currency'))

    account = double('account', balance: 0, currency: double('currency'),
                                transactions: double('transactions', none?: false))
    allow(account).to receive(:reload).and_return(account)
    allow(account).to receive(:transfer_funds)
    allow(::Financial::Account).to receive(:find_or_create_for_entity_and_currency).and_return(account)
    allow(::Financial::VirtualLedgerService).to receive(:record_transfer)
  end

  def stub_locations
    earth = double('earth', id: 1, identifier: 'EARTH-01', name: 'Earth')
    luna = double('luna', id: 2, identifier: 'LUNA-01', name: 'Luna')
    allow(::CelestialBodies::CelestialBody).to receive(:find_or_create_by!).and_return(earth, luna)

    site = double('site', name: 'Test Site', coordinates: '0.0 0.0', celestial_body: luna)
    allow(site).to receive(:update!)
    allow(::Location::CelestialLocation).to receive(:find_or_create_by!).and_return(site)

    settlement_items = double('settlement items', count: 0)
    allow(settlement_items).to receive_message_chain(:order, :limit).and_return([])
    settlement = double('landing settlement',
                        name: 'LDC Demonstrator Base',
                        inventory: double('settlement inventory', items: settlement_items),
                        owner: double('owner', name: 'Test Org'),
                        location: site)
    allow(::Settlement::BaseSettlement).to receive(:find_or_create_by!).and_return(settlement)
  end

  def stub_craft_and_cargo
    craft_items = double('craft items', create!: nil, find_by: nil, each: nil)
    lander = double('lander', name: 'Test Lander', deployed: true,
                              inventory: double('craft inventory', items: craft_items))
    allow(lander).to receive(:update!)
    allow(::Craft::Transport::HeavyLander).to receive(:create!).and_return(lander)

    craft_data = { 'name' => 'Test Craft', 'recommended_fit' => {} }
    allow(::Lookup::CraftLookupService).to receive(:new)
      .and_return(double('craft lookup', find_craft: craft_data))
    allow(::Lookup::UnitLookupService).to receive(:new)
      .and_return(double('unit lookup', find_unit: nil))

    blueprints = double('blueprint lookup')
    allow(blueprints).to receive(:find_blueprint) do |id|
      { 'id' => id, 'physical_properties' => { 'empty_mass_kg' => 10 } }
    end
    allow(::Lookup::BlueprintLookupService).to receive(:new).and_return(blueprints)
  end

  def stub_satellite
    satellite = double('satellite', name: 'Test Satellite', craft_name: 'Test Craft',
                                    owner: nil, deployed: true,
                                    base_units: [], base_modules: [])
    allow(satellite).to receive(:update!)
    allow(satellite).to receive(:reload)
    allow(satellite).to receive(:deploy)
    allow(::Manufacturing::CraftFactory).to receive(:build_from_blueprint).and_return(satellite)
    allow(::FittingService).to receive(:fit!).and_return(double('fit result', errors: []))
  end

  # Runs the task inside a rollback boundary and checks nothing was persisted
  def run_task
    counts_before = written_models.map(&:count)
    stdout = StringIO.new
    stderr = StringIO.new
    old_stdout = $stdout
    old_stderr = $stderr
    exit_error = nil

    begin
      ActiveRecord::Base.transaction(requires_new: true) do
        begin
          $stdout = stdout
          $stderr = stderr
          Rake::Task['missions_v2:demonstrator'].invoke
        rescue SystemExit => e
          exit_error = e
        end
        raise ActiveRecord::Rollback
      end
    ensure
      $stdout = old_stdout
      $stderr = old_stderr
    end

    expect(written_models.map(&:count)).to eq(counts_before)
    [exit_error, stdout.string, stderr.string]
  end

  def expect_engine_failure(exit_error, stdout, stderr)
    expect(exit_error).to be_a(SystemExit)
    expect(exit_error.status).to eq(1)
    expect(stderr).to include('StandardError')
    expect(stderr).to include('V2 lacks execute_next_task')
    expect(stderr).to match(/missions_v2_demonstrator_rake_spec\.rb/)
    expect(stdout).not_to include('Demonstrator Mission Complete')
    expect(stdout).not_to match(/Executed \d+ tasks/)
  end

  it 'exits 1 with class/message/backtrace when engine raises on first call' do
    allow(engine_double).to receive(:send).with(:execute_next_task) do
      raise StandardError, 'V2 lacks execute_next_task'
    end

    expect_engine_failure(*run_task)
  end

  it 'exits 1 with class/message/backtrace when engine raises after one successful task' do
    calls = 0
    allow(engine_double).to receive(:send).with(:execute_next_task) do
      calls += 1
      raise StandardError, 'V2 lacks execute_next_task' if calls > 1

      true
    end

    expect_engine_failure(*run_task)
    expect(calls).to eq(2)
  end

  it 'exits 1 with "No tasks executed." when engine returns false on first call' do
    allow(engine_double).to receive(:send).with(:execute_next_task).and_return(false)

    exit_error, stdout, stderr = run_task

    expect(exit_error).to be_a(SystemExit)
    expect(exit_error.status).to eq(1)
    expect(stderr).to include('No tasks executed.')
    expect(stdout).not_to include('Demonstrator Mission Complete')
    expect(stdout).not_to match(/Executed \d+ tasks/)
  end

  it 'exits 0 with success banner and task count when tasks execute' do
    allow(engine_double).to receive(:send).with(:execute_next_task).and_return(true, true, false)

    exit_error, stdout, = run_task

    expect(exit_error).to be_nil
    expect(stdout).to include('Demonstrator Mission Complete')
    expect(stdout).to include('Executed 2 tasks')
  end
end
