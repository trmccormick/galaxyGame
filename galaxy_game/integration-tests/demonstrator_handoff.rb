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

  step "reload records after rake" do
    # The rake finds settlement by name
    @settlement = Settlement::BaseSettlement.find_by(name: 'LDC Demonstrator Base')

    # Try multiple craft model namespaces since the rake uses CraftFactory
    satellites = Craft::Satellite::BaseSatellite.where(owner: @ldc).to_a
    @satellite_count = satellites.size
    @satellite = satellites.first

    puts "  ✓ Settlement found: #{@settlement&.name || 'none'}"
    puts "  ✓ Satellite found: #{@satellite&.name || 'none'}"
  end

  check "one satellite, owned by LDC, deployed, with 7 units and 3 modules" do
    units = @satellite&.base_units&.count
    modules = @satellite&.modules&.count
    puts "    satellites: #{@satellite_count}, units: #{units}, modules: #{modules}"
    @satellite_count == 1 && !!@satellite&.deployed && units == 7 && modules == 3
  end

  check "the satellite's saved orbiting_celestial_body is Luna" do
    body = @satellite&.orbiting_celestial_body&.name
    puts "    orbiting body: #{body.inspect}"
    body == 'Luna'
  end

  check "settlement LDC Demonstrator Base is owned by LDC, is on Luna, and has 11 inventory items" do
    next false unless @settlement

    owned_by_ldc = @settlement.owner_id == @ldc.id
    loc_body = @settlement.location&.celestial_body&.name
    on_luna = loc_body == 'Luna'
    item_count = @settlement.inventory ? @settlement.inventory.items.count : -1

    puts "    owned_by_ldc: #{owned_by_ldc}, on_luna: #{on_luna}, items: #{item_count}"
    owned_by_ldc && on_luna && item_count == 11
  end

  check "no gcc_mining_comms_satellite_mk1 item in settlement or craft inventory" do
    name = 'gcc_mining_comms_satellite_mk1'
    in_settlement = !!@settlement&.inventory&.items&.where(name: name)&.exists?
    in_craft = Craft::BaseCraft.all.any? { |c| c.inventory&.items&.where(name: name)&.exists? }
    puts "    in settlement: #{in_settlement}, in a craft: #{in_craft}"
    !in_settlement && !in_craft
  end

  step "launch charge analysis" do
    ldc_gcc_acc = Financial::Account.find_or_create_for_entity_and_currency(
      accountable_entity: @ldc, currency: Financial::Currency.find_by(symbol: 'GCC')
    )
    astrolift_gcc_acc = Financial::Account.find_or_create_for_entity_and_currency(
      accountable_entity: @astrolift, currency: Financial::Currency.find_by(symbol: 'GCC')
    )

    ldc_gcc_after = ldc_gcc_acc.balance.to_f
    astrolift_gcc_after = astrolift_gcc_acc.balance.to_f

    @ldc_decrease = @ldc_gcc_before - ldc_gcc_after
    @astrolift_increase = astrolift_gcc_after - @astrolift_gcc_before

    puts "  ✓ LDC GCC: #{@ldc_gcc_before} → #{ldc_gcc_after} (decrease: #{@ldc_decrease})"
    puts "  ✓ AstroLift GCC: #{@astrolift_gcc_before} → #{astrolift_gcc_after} (increase: #{@astrolift_increase})"
    puts "  ✓ Actual launch cost (amount LDC went down): #{@ldc_decrease}"
  end

  check "launch charge: LDC went down by exactly what AstroLift went up, amount is above zero and equals 10,154,546.56" do
    puts "    LDC decrease: #{@ldc_decrease}"
    puts "    AstroLift increase: #{@astrolift_increase}"
    puts "    Expected: 10,154,546.56"

    @ldc_decrease > 0 &&
      (@ldc_decrease - @astrolift_increase).abs < 0.01 &&
      (@ldc_decrease - 10_154_546.56).abs < 0.01
  end
end
