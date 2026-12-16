# spec/models/claims/claim_denial_spec.rb
require 'rails_helper'

RSpec.describe Claims::ClaimDenial, type: :model do
  let(:insurance_corp) { Organizations::InsuranceCorporation.create!(name: "Test Insurance Corp", identifier: "INS-001") }
  let(:policy_holder) { create(:player) }
  let(:covered_contract) do
    PlayerContract.create!(
      issuer: policy_holder,
      contract_type: :item_exchange
    )
  end
  let(:policy) do
    InsurancePolicy.create!(
      insurance_corporation: insurance_corp,
      policy_holder: policy_holder,
      covered_contract: covered_contract,
      policy_type: :logistics,
      coverage_amount: 10000.0,
      premium_amount: 500.0,
      coverage_percentage: 0.8,
      risk_factors: { 'route_risk' => 0.7 },
      underwriting_data: { 'score' => 85 }
    )
  end

  subject(:denial) do
    described_class.new(
      policy: policy,
      reason: 'Coverage expired',
      loss_details: { 'cargo_recovered' => false, 'loss_amount' => 3000, 'cause' => 'meteoroid_impact' }
    )
  end

  describe 'native JSON column (no serialize needed)' do
    it 'does not raise ColumnNotSerializableError on access' do
      expect { denial.loss_details }.not_to raise_error
    end

    describe 'loss_details' do
      it 'persists and returns a Hash with string keys' do
        denial.save!
        loaded = described_class.find(denial.id)
        expect(loaded.loss_details).to be_a(Hash)
        expect(loaded.loss_details['cargo_recovered']).to eq(false)
        expect(loaded.loss_details['loss_amount']).to eq(3000)
        expect(loaded.loss_details['cause']).to eq('meteoroid_impact')
      end

      it 'handles nil loss_details' do
        denial.loss_details = nil
        denial.save!
        loaded = described_class.find(denial.id)
        expect(loaded.loss_details).to be_nil
      end

      it 'handles empty hash loss_details' do
        denial.loss_details = {}
        denial.save!
        loaded = described_class.find(denial.id)
        expect(loaded.loss_details).to eq({})
      end

      it 'handles symbol-keyed input (converts to string keys via JSON)' do
        denial.loss_details = { cargo_recovered: true, loss_amount: 1000 }
        denial.save!
        loaded = described_class.find(denial.id)
        expect(loaded.loss_details.keys).to all(be_a(String))
      end

      it 'handles array values' do
        denial.loss_details = { 'items_lost' => ['oxygen', 'water'], 'loss_amount' => 500 }
        denial.save!
        loaded = described_class.find(denial.id)
        expect(loaded.loss_details['items_lost']).to eq(['oxygen', 'water'])
      end

      describe 'stored type assertion' do
        it 'stores as JSON object in the database (not a string)' do
          denial.save!
          loaded = described_class.find(denial.id)
          expect(loaded.loss_details).not_to be_a(String)
        end
      end
    end
  end

  describe 'validations' do
    it 'is valid with valid attributes' do
      expect(denial).to be_valid
    end

    it 'requires reason' do
      denial.reason = nil
      expect(denial).not_to be_valid
    end

    it 'requires a policy' do
      denial.policy = nil
      expect(denial).not_to be_valid
    end
  end
end
