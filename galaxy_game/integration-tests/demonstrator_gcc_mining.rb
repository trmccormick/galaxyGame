# frozen_string_literal: true

require_relative 'support/scenario'

Scenario.run do
  step "ensure required seed records exist (only if missing)" do
    # GCC currency
    Financial::Currency.find_or_create_by!(symbol: 'GCC') do |c|
      c.name = 'Galactic Crypto Currency'
      c.is_system_currency = true
      c.precision = 8
    end

    # USD currency
    Financial::Currency.find_or_create_by!(symbol: 'USD') do |c|
      c.name = 'US Dollar'
      c.is_system_currency = true
      c.precision = 2
    end

    # Earth celestial body (needed by Cape Canaveral location)
    @earth = CelestialBodies::CelestialBody.find_or_create_by!(identifier: 'EARTH-01') do |e|
      e.name = 'Earth'
      e.type = 'CelestialBodies::Planets::Rocky::TerrestrialPlanet'
      e.mass = 5.972e24
      e.size = 6371.0
      e.gravity = 9.807
    end

    # LDC organization
    @ldc = Organizations::BaseOrganization.find_or_create_by!(name: 'Lunar Development Corporation') do |org|
      org.identifier = 'LDC'
      org.organization_type = :development_corporation
      org.description = 'Lunar infrastructure and ISRU operations'
      org.operational_data = { 'is_npc' => true }
    end

    # AstroLift organization
    @astrolift = Organizations::BaseOrganization.find_or_create_by!(name: 'AstroLift') do |org|
      org.identifier = 'ASTROLIFT'
      org.organization_type = :corporation
      org.description = 'Orbital logistics and LEO depot operations'
      org.operational_data = { 'is_npc' => true, 'specialization' => 'orbital_logistics' }
    end

    # Cape Canaveral location (needs Earth celestial body)
    @cape_location = Location::CelestialLocation.find_or_create_by!(name: 'Cape Canaveral, Florida') do |loc|
      loc.celestial_body = @earth
      loc.coordinates = '28.57°N 80.65°W'
    end

    # Cape Canaveral Spaceport settlement (seeded in seeds.rb)
    cape_spaceport = Settlement::BaseSettlement.find_or_create_by!(name: 'Cape Canaveral Spaceport') do |s|
      s.settlement_type = 'base'
      s.current_population = 0
      s.owner = @astrolift
      s.operational_data = {}
    end

    @cape_location.update!(locationable: cape_spaceport) if @cape_location.locationable.nil?

    puts "  ✓ All seed records ensured"
  end

  step "load rake tasks and invoke demonstrator mission" do
    require 'rake'
    Rake::Task.define_task(:environment)
    load Rails.root.join('lib/tasks/missions_v2_demonstrator.rake').to_s

    # Capture GCC balances BEFORE the rake runs (via accounts keyed by entity + currency)
    ldc_gcc_acc = Financial::Account.find_or_create_for_entity_and_currency(
      accountable_entity: @ldc, currency: Financial::Currency.find_by(symbol: 'GCC')
    )
    astrolift_gcc_acc = Financial::Account.find_or_create_for_entity_and_currency(
      accountable_entity: @astrolift, currency: Financial::Currency.find_by(symbol: 'GCC')
    )

    @ldc_gcc_before = ldc_gcc_acc.balance.to_f
    @astrolift_gcc_before = astrolift_gcc_acc.balance.to_f
    @ldc_gcc_before += 100_000 if ldc_gcc_acc.transactions.none?
    @astrolift_gcc_before += 10_000 if astrolift_gcc_acc.transactions.none?

    puts "  ✓ LDC GCC before: #{@ldc_gcc_before}"
    puts "  ✓ AstroLift GCC before: #{@astrolift_gcc_before}"

    Rake::Task['missions_v2:demonstrator'].invoke

    puts "  ✓ Rake completed"
  end

  step "find the satellite and its GCC account" do
    @satellite = Craft::Satellite::BaseSatellite.where(owner: @ldc).first
    gcc = Financial::Currency.find_by(symbol: 'GCC')
    @gcc_account = Financial::Account.find_or_create_for_entity_and_currency(accountable_entity: @ldc, currency: gcc)
    @gcc_before = @gcc_account.reload.balance.to_f
    puts "  mining units: #{@satellite.mining_units.count}"
    puts "  power generation: #{@satellite.power_generation}, usage: #{@satellite.power_usage}"
    puts "  account used by satellite: #{@satellite.account&.currency&.symbol}"
  end

  step "run 3 ticks" do
    @errors = []
    3.times do |i|
      begin
        @satellite.reload.process_tick(1)
      rescue StandardError => e
        @errors << "tick #{i + 1}: #{e.class}: #{e.message.lines.first&.strip}"
      end
    end
    @errors.each { |err| puts "  #{err}" }
    @mined = MiningLog.where(owner_id: @satellite.id).sum(:amount_mined).to_f
    @gcc_rise = @gcc_account.reload.balance.to_f - @gcc_before
    puts "  mined (from MiningLog): #{@mined}"
    puts "  GCC account rose by: #{@gcc_rise}"
  end

  check("the ticks ran without errors") { @errors.empty? }
  check("GCC mined is above zero") { @mined > 0 }
  check("the LDC GCC account rose by exactly the mined amount") { @mined > 0 && (@gcc_rise - @mined).abs < 0.01 }
end
