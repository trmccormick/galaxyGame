# app/models/claims/claim_payout.rb
module Claims
  class ClaimPayout < ApplicationRecord
    self.table_name = 'claims_claim_payouts'

    belongs_to :policy, class_name: 'InsurancePolicy'

    attribute :amount, :float
    # loss_details is native json type — no serialize needed

    validates :amount, numericality: { greater_than: 0 }
  end
end
