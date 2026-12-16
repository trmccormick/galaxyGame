# spec/models/insurance_policy_spec.rb
require 'rails_helper'

RSpec.describe InsurancePolicy, type: :model do
  let(:insurance_corp) { Organizations::InsuranceCorporation.create!(name: "Test Insurance Corp", identifier: "INS-001") }
  let(:policy_holder) { create(:player) }
  let(:covered_contract) do
    PlayerContract.create!(
      issuer: policy_holder,
      contract_type: :item_exchange
    )
  end

  subject(:policy) do
    described_class.new(
      insurance_corporation: insurance_corp,
      policy_holder: policy_holder,
      covered_contract: covered_contract,
      policy_type: :logistics,
      coverage_amount: 10000.0,
      premium_amount: 500.0,
      deductible: 100.0,
      coverage_percentage: 0.8,
      risk_factors: { 'route_risk' => 0.7, 'contractor_reliability' => 0.9, 'cargo_value' => 5000 },
      underwriting_data: { 'score' => 85, 'notes' => 'approved', 'risk_tier' => 'standard' }
    )
  end

  describe 'native JSON columns (no serialize needed)' do
    it 'does not raise ColumnNotSerializableError on access' do
      expect { policy.risk_factors }.not_to raise_error
      expect { policy.underwriting_data }.not_to raise_error
    end

    describe 'risk_factors' do
      it 'persists and returns a Hash with string keys' do
        policy.save!
        loaded = described_class.find(policy.id)
        expect(loaded.risk_factors).to be_a(Hash)
        expect(loaded.risk_factors['route_risk']).to eq(0.7)
        expect(loaded.risk_factors['contractor_reliability']).to eq(0.9)
        expect(loaded.risk_factors['cargo_value']).to eq(5000)
      end

      it 'handles nil risk_factors' do
        policy.risk_factors = nil
        policy.save!
        loaded = described_class.find(policy.id)
        expect(loaded.risk_factors).to be_nil
      end

      it 'handles empty hash risk_factors' do
        policy.risk_factors = {}
        policy.save!
        loaded = described_class.find(policy.id)
        expect(loaded.risk_factors).to eq({})
      end

      it 'handles symbol-keyed input (converts to string keys via JSON)' do
        policy.risk_factors = { route_risk: 0.5, contractor_reliability: 0.8 }
        policy.save!
        loaded = described_class.find(policy.id)
        expect(loaded.risk_factors.keys).to all(be_a(String))
      end

      it 'handles array values' do
        policy.risk_factors = { 'route_risk' => 0.7, 'tags' => ['high_value', 'long_haul'] }
        policy.save!
        loaded = described_class.find(policy.id)
        expect(loaded.risk_factors['tags']).to eq(['high_value', 'long_haul'])
      end
    end

    describe 'underwriting_data' do
      it 'persists and returns a Hash with string keys' do
        policy.save!
        loaded = described_class.find(policy.id)
        expect(loaded.underwriting_data).to be_a(Hash)
        expect(loaded.underwriting_data['score']).to eq(85)
        expect(loaded.underwriting_data['notes']).to eq('approved')
        expect(loaded.underwriting_data['risk_tier']).to eq('standard')
      end

      it 'handles nil underwriting_data' do
        policy.underwriting_data = nil
        policy.save!
        loaded = described_class.find(policy.id)
        expect(loaded.underwriting_data).to be_nil
      end

      it 'handles empty hash underwriting_data' do
        policy.underwriting_data = {}
        policy.save!
        loaded = described_class.find(policy.id)
        expect(loaded.underwriting_data).to eq({})
      end
    end

    describe 'stored type assertion' do
      it 'stores as JSON object in the database (not a string)' do
        policy.save!
        loaded = described_class.find(policy.id)
        expect(loaded.risk_factors).not_to be_a(String)
        expect(loaded.underwriting_data).not_to be_a(String)
      end
    end
  end

  describe 'validations' do
    it 'is valid with valid attributes' do
      expect(policy).to be_valid
    end

    it 'requires coverage_amount > 0' do
      policy.coverage_amount = 0
      expect(policy).not_to be_valid
    end

    it 'requires premium_amount > 0' do
      policy.premium_amount = -1
      expect(policy).not_to be_valid
    end

    it 'requires coverage_percentage between 0 and 1' do
      policy.coverage_percentage = 1.5
      expect(policy).not_to be_valid
    end

    it 'is valid with coverage_percentage = 1.0' do
      policy.coverage_percentage = 1.0
      expect(policy).to be_valid
    end
  end

  describe 'payout_amount' do
    before { policy.save! }

    it 'applies deductible then percentage' do
      # loss=500, deductible=100 => covered_loss=400, payout=400*0.8=320
      expect(policy.payout_amount(500)).to eq(320.0)
    end

    it 'caps at coverage_amount' do
      policy.coverage_amount = 100.0
      policy.save!
      # loss=500, deductible=100 => covered_loss=400, 400*0.8=320, capped to 100
      expect(policy.payout_amount(500)).to eq(100.0)
    end

    it 'handles loss below deductible' do
      # loss=50, deductible=100 => covered_loss=0
      expect(policy.payout_amount(50)).to eq(0)
    end
  end

  describe 'date handling' do
    it 'sets effective_date on create' do
      policy.save!
      expect(policy.effective_date).not_to be_nil
    end

    it 'sets expiration_date to effective_date + 30 days' do
      policy.save!
      expect(policy.expiration_date).to be_within(1.second).of(policy.effective_date + 30.days)
    end
  end
end
