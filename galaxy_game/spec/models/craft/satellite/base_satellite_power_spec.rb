require 'rails_helper'

RSpec.describe Craft::Satellite::BaseSatellite, 'fitted battery power' do
  FakeBatteryUnit = Struct.new(:operational_data) do
    def save!
      true
    end
  end

  let(:unit) do
    FakeBatteryUnit.new({ 'battery' => { 'capacity' => 4.0, 'current_charge' => 3.0,
                                         'max_charge_rate_kw' => 4.0, 'max_discharge_rate_kw' => 4.0 } })
  end
  let(:satellite) { described_class.new }

  def run_tick(generation:, usage:)
    allow(satellite).to receive(:base_units).and_return([unit])
    allow(satellite).to receive(:power_generation).and_return(generation)
    allow(satellite).to receive(:power_usage).and_return(usage)
    allow(satellite).to receive(:mine_gcc)
    satellite.process_tick
  end

  def charge
    unit.operational_data['battery']['current_charge']
  end

  it 'draws only the shortfall and keeps mining' do
    run_tick(generation: 4.4, usage: 5.2)
    expect(charge).to be_within(0.001).of(2.2)
    expect(satellite).to have_received(:mine_gcc)
  end

  it 'recharges from spare power up to capacity' do
    run_tick(generation: 4.4, usage: 4.0)
    expect(charge).to be_within(0.001).of(3.4)
  end

  it 'does not mine or drain when the battery cannot cover the shortfall' do
    run_tick(generation: 0.0, usage: 4.0)
    expect(charge).to eq(3.0)
    expect(satellite).not_to have_received(:mine_gcc)
  end
end
