require 'rails_helper'

RSpec.describe EnergyManagement, 'power use by mode' do
  def unit_in(mode)
    Units::BaseUnit.new(
      unit_type: 'test_unit',
      operational_data: {
        'operational_properties' => { 'power_consumption_kw' => 0.6 },
        'operational_modes' => {
          'current_mode' => mode,
          'available_modes' => [
            { 'name' => 'off', 'power_draw' => 0 },
            { 'name' => 'firing', 'power_draw' => 0.6 }
          ]
        }
      }
    )
  end

  it 'uses the draw of the current mode' do
    expect(unit_in('off').power_usage).to eq(0)
    expect(unit_in('firing').power_usage).to eq(0.6)
  end

  it 'falls back to power_consumption_kw when the mode is unknown' do
    expect(unit_in('missing').power_usage).to eq(0.6)
  end
end
