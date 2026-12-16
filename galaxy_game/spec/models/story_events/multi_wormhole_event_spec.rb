# spec/models/story_events/multi_wormhole_event_spec.rb
require 'rails_helper'
# MultiWormholeEvent is defined at top-level in story_events/ directory;
# Zeitwerk does not autoload it (namespace mismatch). Explicit require for testing.
require Rails.root.join('app/models/story_events/multi_wormhole_event')

RSpec.describe MultiWormholeEvent, type: :model do
  let(:trigger_system) { create(:solar_system) }
  let(:system_a) { create(:solar_system, name: 'Alpha Centauri') }
  let(:system_b) { create(:solar_system, name: 'Sirius') }

  subject(:event) do
    described_class.new(
      trigger_system: trigger_system,
      system_a: system_a,
      system_b: system_b,
      event_status: :triggered,
      stability_window_hours: 48,
      system_assessments: { 'threat_level' => 'high', 'affected_systems' => ['alpha_cen_a', 'alpha_cen_b'] },
      strategic_decisions: { 'action' => 'evacuate', 'priority' => 'critical' },
      stabilization_results: { 'efforts_deployed' => 3, 'success_rate' => 0.65 },
      learning_patterns: { 'pattern_type' => 'cascade', 'confidence' => 0.82 },
      event_characteristics: { 'counterbalance_quality' => 0.9, 'stabilization_efforts' => 2 }
    )
  end

  describe 'native JSON columns (no serialize needed)' do
    it 'does not raise ColumnNotSerializableError on access' do
      expect { event.system_assessments }.not_to raise_error
      expect { event.strategic_decisions }.not_to raise_error
      expect { event.stabilization_results }.not_to raise_error
      expect { event.learning_patterns }.not_to raise_error
      expect { event.event_characteristics }.not_to raise_error
    end

    describe 'system_assessments' do
      it 'persists and returns a Hash with string keys' do
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.system_assessments).to be_a(Hash)
        expect(loaded.system_assessments['threat_level']).to eq('high')
        expect(loaded.system_assessments['affected_systems']).to eq(['alpha_cen_a', 'alpha_cen_b'])
      end

      it 'handles nil system_assessments' do
        event.system_assessments = nil
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.system_assessments).to be_nil
      end

      it 'handles empty hash system_assessments' do
        event.system_assessments = {}
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.system_assessments).to eq({})
      end

      it 'handles symbol-keyed input (converts to string keys via JSON)' do
        event.system_assessments = { threat_level: 'medium', confidence: 0.75 }
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.system_assessments.keys).to all(be_a(String))
      end

      it 'handles array values' do
        event.system_assessments = { 'affected_systems' => ['alpha_cen_a', 'alpha_cen_b'], 'threat_level' => 'high' }
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.system_assessments['affected_systems']).to eq(['alpha_cen_a', 'alpha_cen_b'])
      end
    end

    describe 'strategic_decisions' do
      it 'persists and returns a Hash with string keys' do
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.strategic_decisions).to be_a(Hash)
        expect(loaded.strategic_decisions['action']).to eq('evacuate')
        expect(loaded.strategic_decisions['priority']).to eq('critical')
      end

      it 'handles nil strategic_decisions' do
        event.strategic_decisions = nil
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.strategic_decisions).to be_nil
      end

      it 'handles empty hash strategic_decisions' do
        event.strategic_decisions = {}
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.strategic_decisions).to eq({})
      end
    end

    describe 'stabilization_results' do
      it 'persists and returns a Hash with string keys' do
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.stabilization_results).to be_a(Hash)
        expect(loaded.stabilization_results['efforts_deployed']).to eq(3)
        expect(loaded.stabilization_results['success_rate']).to eq(0.65)
      end

      it 'handles nil stabilization_results' do
        event.stabilization_results = nil
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.stabilization_results).to be_nil
      end

      it 'handles empty hash stabilization_results' do
        event.stabilization_results = {}
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.stabilization_results).to eq({})
      end
    end

    describe 'learning_patterns' do
      it 'persists and returns a Hash with string keys' do
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.learning_patterns).to be_a(Hash)
        expect(loaded.learning_patterns['pattern_type']).to eq('cascade')
        expect(loaded.learning_patterns['confidence']).to eq(0.82)
      end

      it 'handles nil learning_patterns' do
        event.learning_patterns = nil
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.learning_patterns).to be_nil
      end

      it 'handles empty hash learning_patterns' do
        event.learning_patterns = {}
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.learning_patterns).to eq({})
      end
    end

    describe 'event_characteristics' do
      it 'persists and returns a Hash with string keys' do
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.event_characteristics).to be_a(Hash)
        expect(loaded.event_characteristics['counterbalance_quality']).to eq(0.9)
        expect(loaded.event_characteristics['stabilization_efforts']).to eq(2)
      end

      it 'handles nil event_characteristics' do
        event.event_characteristics = nil
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.event_characteristics).to be_nil
      end

      it 'handles empty hash event_characteristics' do
        event.event_characteristics = {}
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.event_characteristics).to eq({})
      end
    end

    describe 'Array-valued data' do
      it 'persists array values in JSON columns' do
        event.system_assessments = { 'affected_systems' => ['alpha_cen_a', 'alpha_cen_b'], 'threat_level' => 'high' }
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.system_assessments['affected_systems']).to eq(['alpha_cen_a', 'alpha_cen_b'])
      end
    end

    describe 'stored type assertion' do
      it 'stores as JSON object in the database (not a string)' do
        event.save!
        loaded = described_class.find(event.id)
        expect(loaded.system_assessments).not_to be_a(String)
        expect(loaded.strategic_decisions).not_to be_a(String)
        expect(loaded.stabilization_results).not_to be_a(String)
        expect(loaded.learning_patterns).not_to be_a(String)
        expect(loaded.event_characteristics).not_to be_a(String)
      end
    end
  end

  describe 'validations' do
    it 'is valid with valid attributes' do
      expect(event).to be_valid
    end

    it 'requires event_status' do
      event.event_status = nil
      expect(event).not_to be_valid
    end

    it 'requires stability_window_hours > 0' do
      event.stability_window_hours = 0
      expect(event).not_to be_valid
    end

    it 'does not require a trigger_system (belongs_to is optional)' do
      event.trigger_system = nil
      expect(event).to be_valid
    end
  end

  describe 'enums' do
    it 'has expected event_status values' do
      expect(described_class.event_statuses.keys).to include('triggered', 'assessing', 'deciding', 'executing', 'completed', 'failed')
    end
  end

  describe 'scopes' do
    before do
      event.save!
    end

    it 'active scope excludes completed events' do
      event.event_status = :completed
      event.save!
      expect(described_class.active).not_to include(event)
    end

    it 'active scope includes triggered events' do
      expect(described_class.active).to include(event)
    end
  end

  describe 'class method trigger_event' do
    it 'creates a new event with triggered status' do
      evt = described_class.trigger_event(trigger_system, system_a, system_b, { counterbalance_quality: 1.0 })
      expect(evt).to be_triggered
      expect(evt.trigger_system).to eq(trigger_system)
      expect(evt.system_a).to eq(system_a)
      expect(evt.system_b).to eq(system_b)
    end

    it 'sets stability_window_hours based on characteristics' do
      evt = described_class.trigger_event(trigger_system, system_a, system_b, { counterbalance_quality: 1.0, stabilization_efforts: 0 })
      expect(evt.stability_window_hours).to eq(48)
    end
  end

  describe 'stability_remaining_hours' do
    before do
      event.save!
    end

    it 'returns remaining hours for triggered events' do
      event.triggered_at = Time.current - 2.hours
      event.save!
      # Event was just created, so should have full window
      expect(event.stability_remaining_hours).to be > 0
    end

    it 'returns 0 for completed events' do
      event.event_status = :completed
      event.completed_at = Time.current - 1.hour
      event.save!
      expect(event.stability_remaining_hours).to eq(0)
    end
  end

  describe 'Zeitwerk loading note' do
    it 'can be loaded via explicit constant (may fail under Zeitwerk due to namespace mismatch)' do
      # MultiWormholeEvent is defined at top-level in story_events/ directory.
      # Under Zeitwerk, this may not autoload correctly. We test explicit load only.
      expect { described_class }.not_to raise_error
    end
  end
end
