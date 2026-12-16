# spec/models/claims/claim_payout_spec.rb
require 'rails_helper'

RSpec.describe Claims::ClaimPayout, type: :model do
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

  subject(:payout) do
    described_class.new(
      policy: policy,
      amount: 3200.0,
      loss_details: { 'cargo_recovered' => true, 'loss_amount' => 4000, 'recovery_rate' => 0.8 }
    )
  end

  describe 'native JSON column (no serialize needed)' do
    it 'does not raise ColumnNotSerializableError on access' do
      expect { payout.loss_details }.not_to raise_error
    end

    describe 'loss_details' do
      it 'persists and returns a Hash with string keys' do
        payout.save!
        loaded = described_class.find(payout.id)
        expect(loaded.loss_details).to be_a(Hash)
        expect(loaded.loss_details['cargo_recovered']).to eq(true)
        expect(loaded.loss_details['loss_amount']).to eq(4000)
        expect(loaded.loss_details['recovery_rate']).to eq(0.8)
      end

      it 'handles nil loss_details' do
        payout.loss_details = nil
        payout.save!
        loaded = described_class.find(payout.id)
        expect(loaded.loss_details).to be_nil
      end

      it 'handles empty hash loss_details' do
        payout.loss_details = {}
        payout.save!
        loaded = described_class.find(payout.id)
        expect(loaded.loss_details).to eq({})
      end

      it 'handles symbol-keyed input (converts to string keys via JSON)' do
        payout.loss_details = { cargo_recovered: false, loss_amount: 2000 }
        payout.save!
        loaded = described_class.find(payout.id)
        expect(loaded.loss_details.keys).to all(be_a(String))
      end

      it 'handles array values' do
        payout.loss_details = { 'items_lost' => ['fuel', 'oxygen'], 'loss_amount' => 1500 }
        payout.save!
        loaded = described_class.find(payout.id)
        expect(loaded.loss_details['items_lost']).to eq(['fuel', 'oxygen'])
      end

      describe 'stored type assertion' do
        it 'stores as JSON object in the database (not a string)' do
          payout.save!
          loaded = described_class.find(payout.id)
          expect(loaded.loss_details).not_to be_a(String)
        end
      end
    end
  end

  describe 'validations' do
    it 'is valid with valid attributes' do
      expect(payout).to be_valid
    end

    it 'requires amount > 0' do
      payout.amount = 0
      expect(payout).not_to be_valid
    end

    it 'requires a policy' do
      payout.policy = nil
      expect(payout).not_to be_valid
    end
  end
end
