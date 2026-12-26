# spec/services/launch_payment_service_spec.rb
require 'rails_helper'

RSpec.describe LaunchPaymentService, type: :service do
  let(:customer) { create(:organization) }
  let(:provider) { create(:organization) }
  let(:usd) { Financial::Currency.find_by(symbol: 'USD') || create(:currency, symbol: 'USD', name: 'US Dollar') }

  before do
    # Customer and provider each have a USD account (copy the setup style in spec/models/financial/bond_spec.rb).
    Financial::Account.create!(accountable: customer, currency: usd, balance: 50)
    Financial::Account.create!(accountable: provider, currency: usd, balance: 0)
  end

  describe '.pay_for_launch!' do
    it 'issues a bond when the customer cannot pay the full cost' do
      # Customer balance (50 USD) < launch cost (100 kg × 10 = 1000 USD).
      craft = instance_double('Craft::Base')
      allow(craft).to receive(:calculate_mass).and_return(100)

      launch_config = {
        pricing: { cost_per_kg: 10, currency: 'USD' },
        payment: {
          methods: [{ currency: 'USD', max_percentage: 100 }],
          allow_bonds: true,
          bond_terms: { maturity_days: 180 }
        }
      }

      result = LaunchPaymentService.pay_for_launch!(
        craft: craft,
        customer_accounts: { usd: customer.accounts.first },
        provider_accounts: { usd: provider.accounts.first },
        launch_config: launch_config
      )

      expect(result[:success]).to be true
      expect(customer.accounts.sum(:balance)).to eq(0)
      expect(Financial::Bond.count).to eq(1)
    end
  end
end
