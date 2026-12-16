# app/models/claims/claim_denial.rb
module Claims
  class ClaimDenial < ApplicationRecord
    self.table_name = 'claims_claim_denials'

    belongs_to :policy, class_name: 'InsurancePolicy'

    attribute :reason, :string
    # loss_details is native json type — no serialize needed

    validates :reason, presence: true
  end
end
