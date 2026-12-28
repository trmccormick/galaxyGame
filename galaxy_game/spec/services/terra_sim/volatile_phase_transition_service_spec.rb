require 'rails_helper'

RSpec.describe TerraSim::VolatilePhaseTransitionService do
  let(:planet) { create(:terrestrial_planet, name: "TestPlanet") }
  subject(:service) { described_class.new(planet) }

  describe '#add_to_atmosphere' do
    it 'normalizes released gas against existing gases so all gases are included in the total' do
      # Seed atmosphere with non-zero pressure so calculate_atmospheric_mass works
      planet.atmosphere.update!(pressure: 1.0)

      # Seed atmosphere with N2 at 80% and O2 at 20%
      n2_gas = CelestialBodies::Materials::Gas.create!(
        name: 'N2', percentage: 80, molar_mass: 28.01,
        atmosphere: planet.atmosphere
      )
      o2_gas = CelestialBodies::Materials::Gas.create!(
        name: 'O2', percentage: 20, molar_mass: 32.00,
        atmosphere: planet.atmosphere
      )

      # CO2 release equal to 10% of atmospheric mass
      co2_release_amount = (planet.atmosphere.pressure * 101_325) *
                           (4 * Math::PI * planet.radius**2) / planet.gravity * 0.1

      released = { 'CO2' => co2_release_amount }

      # Call the private method via send
      service.send(:add_to_atmosphere, released)

      gases = planet.atmosphere.gases.to_h { |g| [g.name, g.percentage] }

      expect(gases['CO2']).to be_within(0.1).of(9.09)
      expect(gases['N2']).to be_within(0.1).of(72.73)
      expect(gases['O2']).to be_within(0.1).of(18.18)

      # Total must still sum to 100
      expect(gases.values.sum).to be_within(0.1).of(100)
    end
  end
end
