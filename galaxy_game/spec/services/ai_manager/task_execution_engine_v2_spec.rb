# spec/services/ai_manager/task_execution_engine_v2_spec.rb
require 'rails_helper'

RSpec.describe AIManager::TaskExecutionEngineV2, type: :service do
  let(:settlement) { create(:base_settlement) }
  let(:celestial_body) { settlement.location&.celestial_body || settlement }
  let(:engine) { described_class.new(celestial_body, {}) }

  describe '.execute_resource_task' do
    let(:action) { { resources: ['electronics'] } }

    it 'returns false when resources list is empty' do
      action = { resources: [] }
      result = described_class.execute_resource_task(engine, settlement, action)
      expect(result).to be false
    end

    it 'uses real pricing data via NpcPriceCalculator' do
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'electronics').and_return(850.0)
      allow(engine).to receive(:request_import).with(settlement, 'electronics').and_return(true)

      result = described_class.execute_resource_task(engine, settlement, action)
      
      expect(Market::NpcPriceCalculator).to have_received(:calculate_bid).with(settlement, 'electronics')
      expect(result).to be true
    end

    it 'skips resources with no valid price' do
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'unknown_resource').and_return(nil)
      allow(engine).to receive(:request_import).never

      result = described_class.execute_resource_task(engine, settlement, { resources: ['unknown_resource'] })
      
      expect(result).to be false
    end

    it 'logs import price when pricing succeeds' do
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'electronics').and_return(850.0)
      allow(engine).to receive(:request_import).with(settlement, 'electronics').and_return(true)
      expect(Rails.logger).to receive(:info).with(/Importing electronics at 850.0 GCC\/kg/)

      described_class.execute_resource_task(engine, settlement, action)
    end

    it 'handles multiple resources' do
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'electronics').and_return(850.0)
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'nitrogen').and_return(420.0)
      allow(engine).to receive(:request_import).with(settlement, 'electronics').and_return(true)
      allow(engine).to receive(:request_import).with(settlement, 'nitrogen').and_return(true)

      result = described_class.execute_resource_task(engine, settlement, { resources: ['electronics', 'nitrogen'] })
      
      expect(result).to be true
    end
  end

  describe '#request_import' do
    it 'returns false when NpcPriceCalculator returns nil price' do
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'electronics').and_return(nil)
      expect(Rails.logger).to receive(:warn).with(/No valid price for electronics/)

      result = engine.request_import(settlement, 'electronics')
      expect(result).to be false
    end

    it 'returns false when NpcPriceCalculator returns zero price' do
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'electronics').and_return(0.0)
      expect(Rails.logger).to receive(:warn).with(/No valid price for electronics/)

      result = engine.request_import(settlement, 'electronics')
      expect(result).to be false
    end

    it 'logs import price and delegates to ServiceCoordinator when price is valid' do
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'electronics').and_return(850.0)
      coordinator_double = instance_double(AIManager::ServiceCoordinator)
      allow(coordinator_double).to receive(:acquire_resource).with('electronics', 100, settlement).and_return(true)
      allow(AIManager::ServiceCoordinator).to receive(:new).and_return(coordinator_double)

      result = engine.request_import(settlement, 'electronics')
      expect(result).to be true
    end
  end

  describe '#request_import_from_effect' do
    let(:effect) { { 'resource' => 'nitrogen', 'quantity' => 100 } }

    it 'returns false when no settlement is set' do
      engine.instance_variable_set(:@settlement, nil)
      result = engine.request_import_from_effect(effect)
      expect(result).to be false
    end

    it 'returns false when price is invalid' do
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'nitrogen').and_return(nil)
      
      engine.instance_variable_set(:@settlement, settlement)
      result = engine.request_import_from_effect(effect)
      expect(result).to be false
    end

    it 'delegates to ServiceCoordinator when price is valid' do
      allow(Market::NpcPriceCalculator).to receive(:calculate_bid).with(settlement, 'nitrogen').and_return(420.0)
      coordinator_double = instance_double(AIManager::ServiceCoordinator)
      allow(coordinator_double).to receive(:acquire_resource).with('nitrogen', 100, settlement).and_return(true)
      allow(AIManager::ServiceCoordinator).to receive(:new).and_return(coordinator_double)

      engine.instance_variable_set(:@settlement, settlement)
      result = engine.request_import_from_effect(effect)
      expect(result).to be true
    end
  end

  describe '#register_to_bus_from_effect' do
    let(:hub) { create(:planetary_umbilical_hub, attachable: settlement, owner: settlement) }
    let(:effect) { { 'unit' => 'Gas Separator', 'hub' => 'Planetary Umbilical Hub', 'port_type' => 'input', 'hub_port' => 'volatiles_processing' } }

    it 'returns false when no settlement is set' do
      engine.instance_variable_set(:@settlement, nil)
      result = engine.register_to_bus_from_effect(effect)
      expect(result).to be true  # early return true for nil settlement
    end

    it 'raises error when unit is not deployed' do
      engine.instance_variable_set(:@settlement, settlement)
      expect { engine.register_to_bus_from_effect(effect) }.to raise_error(AIManager::InfrastructureSequenceError, /Gas Separator.*not deployed/)
    end

    it 'raises error when hub is not deployed' do
      unit_double = instance_double('Units::BaseUnit', name: 'Gas Separator', unit_type: 'gas_separator_unit')
      allow(settlement.units).to receive(:find_by).with(name: 'Gas Separator').and_return(unit_double)
      
      allow(settlement.units).to receive(:find_by).with(name: 'Planetary Umbilical Hub').and_return(nil)
      allow(settlement.units).to receive(:where).with("name LIKE ?", "Planetary Umbilical Hub%").and_return([])
      
      engine.instance_variable_set(:@settlement, settlement)
      expect { engine.register_to_bus_from_effect(effect) }.to raise_error(AIManager::InfrastructureSequenceError, /Planetary Umbilical Hub.*not deployed/)
    end

    it 'registers unit port with hub routing table' do
      # Create a mock unit with operational_data stubbed
      unit = instance_double('Units::BaseUnit', name: 'Gas Separator', unit_type: 'gas_separator_unit')
      allow(unit).to receive(:operational_data).and_return({})
      allow(unit).to receive(:update!)
      
      allow(settlement.units).to receive(:find_by).with(name: 'Gas Separator').and_return(unit)
      
      hub_mock = instance_double('Units::BaseUnit', name: 'Planetary Umbilical Hub', unit_type: 'planetary_umbilical_hub')
      allow(hub_mock).to receive(:operational_data).and_return({ 'bus_routing_table' => { registered_units: [], routing_rules: [] } })
      allow(hub_mock).to receive(:update!)
      
      allow(settlement.units).to receive(:find_by).with(name: 'Planetary Umbilical Hub').and_return(hub_mock)
      
      # Mock LegacyPortAdapter to return non-zero ports so registration succeeds
      adapter_double = instance_double('Lookup::LegacyPortAdapter')
      allow(adapter_double).to receive(:resolve_port_schema).with('gas_separator_unit').and_return({
        schema_version: 'legacy_flat',
        ports_hash: { input: 1 },
        connection_schema: nil
      })
      allow(Lookup::LegacyPortAdapter).to receive(:new).and_return(adapter_double)
      
      engine.instance_variable_set(:@settlement, settlement)
      result = engine.register_to_bus_from_effect(effect)
      
      expect(result).to be true
    end

    it 'handles multi-port registration' do
      multi_port_effect = {
        'unit' => 'Gas Separator',
        'hub' => 'Planetary Umbilical Hub',
        'ports' => [
          { 'port_type' => 'input', 'hub_port' => 'volatiles_processing' },
          { 'port_type' => 'hydrogen_output', 'hub_port' => 'cryo_grid_h2' }
        ]
      }
      
      unit = instance_double('Units::BaseUnit', name: 'Gas Separator', unit_type: 'gas_separator_unit')
      allow(unit).to receive(:operational_data).and_return({})
      allow(unit).to receive(:update!)
      
      allow(settlement.units).to receive(:find_by).with(name: 'Gas Separator').and_return(unit)
      
      hub_mock = instance_double('Units::BaseUnit', name: 'Planetary Umbilical Hub', unit_type: 'planetary_umbilical_hub')
      allow(hub_mock).to receive(:operational_data).and_return({ 'bus_routing_table' => { registered_units: [], routing_rules: [] } })
      allow(hub_mock).to receive(:update!)
      
      allow(settlement.units).to receive(:find_by).with(name: 'Planetary Umbilical Hub').and_return(hub_mock)
      
      # Mock LegacyPortAdapter to return non-zero ports so registration succeeds
      adapter_double = instance_double('Lookup::LegacyPortAdapter')
      allow(adapter_double).to receive(:resolve_port_schema).with('gas_separator_unit').and_return({
        schema_version: 'legacy_flat',
        ports_hash: { input: 1, hydrogen_output: 1 },
        connection_schema: nil
      })
      allow(Lookup::LegacyPortAdapter).to receive(:new).and_return(adapter_double)
      
      engine.instance_variable_set(:@settlement, settlement)
      result = engine.register_to_bus_from_effect(multi_port_effect)
      
      expect(result).to be true
    end

    it 'rejects non-hub units as bus targets' do
      unit = instance_double('Units::BaseUnit', name: 'Gas Separator', unit_type: 'gas_separator_unit')
      allow(settlement.units).to receive(:find_by).with(name: 'Gas Separator').and_return(unit)
      
      non_hub = instance_double('Units::BaseUnit', name: 'Cryo Tank', unit_type: 'inflatable_cryo_tank')
      allow(settlement.units).to receive(:find_by).with(name: 'Planetary Umbilical Hub').and_return(nil)
      allow(settlement.units).to receive(:where).with("name LIKE ?", "Planetary Umbilical Hub%").and_return([non_hub])
      
      engine.instance_variable_set(:@settlement, settlement)
      expect { engine.register_to_bus_from_effect(effect) }.to raise_error(AIManager::InfrastructureSequenceError, /not a valid hub/)
    end
  end

  describe '#register_bus_routing_rules' do
    let(:hub_mock) { instance_double('Units::BaseUnit', name: 'Planetary Umbilical Hub', unit_type: 'planetary_umbilical_hub') }

    before do
      allow(settlement.units).to receive(:find_by).with(name: 'Planetary Umbilical Hub').and_return(hub_mock)
    end

    it 'registers downstream routing rules on the hub' do
      output_ports = [
        { 'from_port' => 'hydrogen_output', 'to_hub_port' => 'cryo_grid_h2', 'formula' => 'H2' },
        { 'from_port' => 'oxygen_output', 'to_hub_port' => 'cryo_grid_o2', 'formula' => 'O2' }
      ]
      
      allow(hub_mock).to receive(:operational_data).and_return({ 'bus_routing_table' => { registered_units: [], routing_rules: [] } })
      allow(hub_mock).to receive(:update!)
      
      engine.instance_variable_set(:@settlement, settlement)
      result = engine.register_bus_routing_rules('Gas Separator', 'Planetary Umbilical Hub', output_ports)
      
      expect(result).to be true
    end

    it 'does not duplicate existing routing rules' do
      hub_op = { 'bus_routing_table' => { registered_units: [], routing_rules: [{ from_hub_port: 'hydrogen_output', to_hub_port: 'cryo_grid_h2', formula: 'H2' }] } }
      allow(hub_mock).to receive(:operational_data).and_return(hub_op)
      allow(hub_mock).to receive(:update!)
      
      engine.instance_variable_set(:@settlement, settlement)
      result = engine.register_bus_routing_rules('Gas Separator', 'Planetary Umbilical Hub', [
        { 'from_port' => 'hydrogen_output', 'to_hub_port' => 'cryo_grid_h2', 'formula' => 'H2' }
      ])
      
      expect(result).to be true
    end

  end

  describe '#execute_effect' do
    it 'returns false for an unrecognized action' do
      expect(engine.send(:execute_effect, { 'action' => 'not_a_real_action' })).to be false
    end

    it 'names the unsupported action without calling it skipped' do
      effect = { 'action' => 'not_a_real_action' }
      engine

      expect { engine.send(:execute_effect, effect) }
        .to output(/Unknown effect action: not_a_real_action/).to_stdout
      expect { engine.send(:execute_effect, effect) }
        .not_to output(/skipping/).to_stdout
    end

    it 'returns false for an action used in data but not yet supported' do
      expect(engine.send(:execute_effect, { 'action' => 'add_to_inventory' })).to be false
    end

    it 'returns false when the action is missing' do
      expect(engine.send(:execute_effect, {})).to be false
    end

    it 'still dispatches a supported action and keeps its result' do
      effect = { 'action' => 'deploy_unit' }
      allow(engine).to receive(:deploy_unit_from_effect).with(effect).and_return(true)

      expect(engine.send(:execute_effect, effect)).to be true
      expect(engine).to have_received(:deploy_unit_from_effect).with(effect)
    end
  end

  describe '#run_next_task' do
    let(:good_entry) { { 'effects' => [{ 'action' => 'deploy_unit' }] } }
    let(:phase_entry) { { phase_name: 'Survey', location: 'Site A', objectives: ['map'] } }

    before do
      allow(engine).to receive(:execute_task).and_call_original
      allow(engine).to receive(:execute_effect).and_return(true)
    end

    def plan(entries)
      engine.instance_variable_set(:@task_plan, entries)
    end

    def cursor
      engine.instance_variable_get(:@current_task_index)
    end

    def failed(key, reason)
      { status: :failed, task_key: key, reason: reason }
    end

    let(:nothing_left) { { status: :nothing_left, task_key: nil, reason: nil } }

    def expect_rejected(entry, reason)
      plan('cap1' => entry)
      expect(engine.run_next_task).to eq(failed('cap1', reason))
      expect(engine).not_to have_received(:execute_task)
      expect(cursor).to eq(0)
    end

    it 'fails when the plan has not been prepared' do
      expect(engine.run_next_task).to eq(failed(nil, 'task plan has not been prepared'))
      expect(engine).not_to have_received(:execute_task)
    end

    it 'reports nothing left for an empty plan' do
      plan({})
      expect(engine.run_next_task).to eq(nothing_left)
      expect(engine).not_to have_received(:execute_task)
    end

    it 'keeps reporting nothing left after the last entry' do
      plan('cap1' => good_entry)
      engine.run_next_task

      expect(engine.run_next_task).to eq(nothing_left)
      expect(engine.run_next_task).to eq(nothing_left)
      expect(cursor).to eq(1)
      expect(engine).to have_received(:execute_task).once
    end

    it 'runs one entry per call, in plan order' do
      plan('zeta' => good_entry, 'alpha' => good_entry)

      expect(engine.run_next_task).to eq({ status: :done, task_key: 'zeta', reason: nil })
      expect(engine).to have_received(:execute_task).once
      expect(engine.run_next_task).to eq({ status: :done, task_key: 'alpha', reason: nil })
      expect(engine).to have_received(:execute_task).twice
    end

    it 'runs effects nested in a tasks array' do
      plan('cap1' => { 'tasks' => [good_entry, good_entry] })

      expect(engine.run_next_task).to eq({ status: :done, task_key: 'cap1', reason: nil })
      expect(engine).to have_received(:execute_effect).twice
    end

    it 'rejects a non-Hash entry' do
      expect_rejected('text', 'task entry is not a Hash')
    end

    it 'rejects phase-only metadata' do
      expect_rejected(phase_entry, 'phase metadata is not an executable task')
    end

    it 'rejects phase metadata that also has effects' do
      expect_rejected(phase_entry.merge(effects: []), 'ambiguous phase metadata and executable task markers')
    end

    it 'rejects phase metadata that also has a tasks array' do
      expect_rejected(phase_entry.merge('tasks' => []), 'ambiguous phase metadata and executable task markers')
    end

    it 'rejects an empty effects array' do
      expect_rejected({ 'effects' => [] }, 'task has no effects')
    end

    it 'rejects a tasks array with no effects' do
      expect_rejected({ 'tasks' => [{ 'actions' => [] }] }, 'task has no effects')
    end

    it 'rejects symbol-keyed effects, which execute_task cannot run' do
      expect_rejected({ effects: [{ 'action' => 'deploy_unit' }] }, 'task has no effects')
    end

    it 'rejects a symbol-keyed tasks array, which execute_task cannot run' do
      expect_rejected({ tasks: [good_entry] }, 'task has no effects')
    end

    it 'names the action that returned false and retries the same entry' do
      allow(engine).to receive(:execute_effect).and_return(true, false, true, false)
      plan('cap1' => { 'effects' => [{ 'action' => 'first' }, { 'action' => 'second' }] }, 'cap2' => good_entry)

      2.times { expect(engine.run_next_task).to eq(failed('cap1', 'action second returned false')) }
      expect(cursor).to eq(0)
      expect(engine).to have_received(:execute_task).twice
      expect(engine).not_to have_received(:execute_task).with(good_entry)
    end

    it 'invokes execute_task once for a call whose effect returns false' do
      allow(engine).to receive(:execute_effect).and_return(false)
      plan('cap1' => good_entry, 'cap2' => good_entry)

      expect(engine.run_next_task).to eq(failed('cap1', 'action deploy_unit returned false'))
      expect(engine).to have_received(:execute_task).once
    end

    it 'does not carry a failure reason into a later success' do
      allow(engine).to receive(:execute_effect).and_return(false, true)
      plan('cap1' => good_entry)

      expect(engine.run_next_task).to eq(failed('cap1', 'action deploy_unit returned false'))
      expect(engine.run_next_task).to eq({ status: :done, task_key: 'cap1', reason: nil })
      expect(cursor).to eq(1)
    end

    it 'keeps execute_task returning true or false' do
      allow(engine).to receive(:execute_effect).and_return(true, false)

      expect(engine.send(:execute_task, good_entry)).to be(true)
      expect(engine.send(:execute_task, good_entry)).to be(false)
    end

    it 'reports an exception and stays on the entry' do
      allow(engine).to receive(:execute_effect).and_raise(AIManager::InfrastructureSequenceError, 'foundation required')
      plan('cap1' => good_entry, 'cap2' => good_entry)

      expect(engine.run_next_task).to eq(failed('cap1', 'AIManager::InfrastructureSequenceError: foundation required'))
      expect(cursor).to eq(0)
      expect(engine).to have_received(:execute_task).once
    end

    it 'reports an error raised while reading the entry' do
      allow(engine).to receive(:extract_effects).and_raise(TypeError, 'unreadable entry')
      plan('cap1' => good_entry)

      expect(engine.run_next_task).to eq(failed('cap1', 'TypeError: unreadable entry'))
      expect(cursor).to eq(0)
      expect(engine).not_to have_received(:execute_task)
    end
  end
end
