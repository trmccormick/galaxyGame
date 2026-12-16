# spec/models/player_contract_spec.rb
require 'rails_helper'

RSpec.describe PlayerContract, type: :model do
  let(:player) { create(:player) }

  subject(:contract) do
    described_class.new(
      issuer: player,
      contract_type: :item_exchange,
      requirements: { 'items' => ['oxygen', 'water'], 'quantity' => 100 },
      reward: { 'credits' => 5000, 'items' => ['fuel'] },
      collateral: { 'amount' => 1000, 'type' => 'credits' },
      security_terms: { 'guarantor' => true, 'penalty_rate' => 0.1 }
    )
  end

  describe 'native JSON columns (no serialize needed)' do
    it 'does not raise ColumnNotSerializableError on access' do
      expect { contract.requirements }.not_to raise_error
      expect { contract.reward }.not_to raise_error
      expect { contract.collateral }.not_to raise_error
      expect { contract.security_terms }.not_to raise_error
    end

    describe 'requirements' do
      it 'persists and returns a Hash with string keys' do
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.requirements).to be_a(Hash)
        expect(loaded.requirements['items']).to eq(['oxygen', 'water'])
        expect(loaded.requirements['quantity']).to eq(100)
      end

      it 'handles nil requirements' do
        contract.requirements = nil
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.requirements).to be_nil
      end

      it 'handles empty hash requirements' do
        contract.requirements = {}
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.requirements).to eq({})
      end

      it 'handles symbol-keyed input (converts to string keys via JSON)' do
        contract.requirements = { items: ['oxygen'], quantity: 50 }
        contract.save!
        loaded = described_class.find(contract.id)
        # JSON serialization normalizes to string keys
        expect(loaded.requirements.keys).to all(be_a(String))
      end
    end

    describe 'reward' do
      it 'persists and returns a Hash with string keys' do
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.reward).to be_a(Hash)
        expect(loaded.reward['credits']).to eq(5000)
        expect(loaded.reward['items']).to eq(['fuel'])
      end

      it 'handles nil reward' do
        contract.reward = nil
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.reward).to be_nil
      end

      it 'handles empty hash reward' do
        contract.reward = {}
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.reward).to eq({})
      end
    end

    describe 'collateral' do
      it 'persists and returns a Hash with string keys' do
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.collateral).to be_a(Hash)
        expect(loaded.collateral['amount']).to eq(1000)
        expect(loaded.collateral['type']).to eq('credits')
      end

      it 'handles nil collateral' do
        contract.collateral = nil
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.collateral).to be_nil
      end

      it 'handles empty hash collateral' do
        contract.collateral = {}
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.collateral).to eq({})
      end
    end

    describe 'security_terms' do
      it 'persists and returns a Hash with string keys' do
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.security_terms).to be_a(Hash)
        expect(loaded.security_terms['guarantor']).to eq(true)
        expect(loaded.security_terms['penalty_rate']).to eq(0.1)
      end

      it 'handles nil security_terms' do
        contract.security_terms = nil
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.security_terms).to be_nil
      end

      it 'handles empty hash security_terms' do
        contract.security_terms = {}
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.security_terms).to eq({})
      end
    end

    describe 'Array-valued data' do
      it 'persists array values in JSON columns' do
        contract.requirements = { 'items' => ['oxygen', 'water'], 'tags' => ['test', 'urgent'] }
        contract.save!
        loaded = described_class.find(contract.id)
        expect(loaded.requirements['tags']).to eq(['test', 'urgent'])
      end
    end

    describe 'stored type assertion' do
      it 'stores as JSON object in the database (not a string)' do
        contract.save!
        # Reload from DB and verify the raw column is not a JSON string
        loaded = described_class.find(contract.id)
        expect(loaded.requirements).not_to be_a(String)
        expect(loaded.reward).not_to be_a(String)
        expect(loaded.collateral).not_to be_a(String)
        expect(loaded.security_terms).not_to be_a(String)
      end
    end
  end

  describe 'value calculation' do
    before { contract.save! }

    it 'calculates value from reward credits for courier contracts' do
      contract.contract_type = :courier
      contract.reward = { 'credits' => 5000 }
      contract.save!
      expect(contract.value).to eq(5000.0)
    end

    it 'calculates value from item requirements for item_exchange contracts' do
      # calculate_item_value iterates over requirements as an array of hashes:
      #   requirements.sum { |req| req['quantity'].to_i * 100 }
      # This expects an Array, not a Hash. Native JSON columns can store arrays.
      contract.contract_type = :item_exchange
      contract.requirements = [{'quantity' => 10}, {'quantity' => 20}]
      contract.save!
      expect(contract.value).to eq(3000)
    end
  end

  describe 'validations' do
    it 'is valid with valid attributes' do
      expect(contract).to be_valid
    end

    it 'requires contract_type' do
      contract.contract_type = nil
      expect(contract).not_to be_valid
    end
  end
end
