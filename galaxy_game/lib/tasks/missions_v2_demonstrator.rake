# lib/tasks/missions_v2_demonstrator.rake
#
# Tests missions_v2 architecture with Demonstrator Mission
# Loads manifest + profile from missions_v2/ and executes via TaskExecutionEngineV2
#
# Usage: docker-compose -f docker-compose.dev.yml exec -T web bundle exec rake missions_v2:demonstrator
#

require 'json'
require 'securerandom'

namespace :missions_v2 do
  desc "Execute Demonstrator Mission from missions_v2 architecture"
  task demonstrator: :environment do
    puts "\n=== MISSIONS_V2: DEMONSTRATOR MISSION EXECUTION ==="
    
    # 1. Load missions_v2 demonstrator manifest and profile
    puts "\n1. Loading missions_v2 demonstrator files..."
    
    manifest_path = GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH.join("hlt_prototype_manifest_v2.json").to_s
    profile_path = GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH.join("hlt_prototype_demonstration_profile_v2.json").to_s
    
    unless File.exist?(manifest_path)
      puts "✗ Manifest not found: #{manifest_path}"
      exit 1
    end
    
    unless File.exist?(profile_path)
      puts "✗ Profile not found: #{profile_path}"
      exit 1
    end
    
    manifest = JSON.parse(File.read(manifest_path))
    profile = JSON.parse(File.read(profile_path))
    
    puts "  ✓ Manifest: #{manifest_path}"
    puts "  ✓ Profile: #{profile_path}"
    puts "  ✓ Mission ID: #{profile['profile_id']}"
    
    cargo_inventory = manifest['cargo']['inventory'] || []
    if cargo_inventory.empty?
      puts "✗ Cargo inventory is missing or empty in manifest."
      exit 1
    end
    puts "  ✓ Cargo items: #{cargo_inventory.length}"
    
    # 2. Find Cape Canaveral location and spaceport settlement (seeded, do not create)
    puts "\n2. Finding Cape Canaveral launch site..."
    
    cape_location = Location::CelestialLocation.find_by(name: "Cape Canaveral, Florida")
    unless cape_location
      abort "FAIL Cape Canaveral location 'Cape Canaveral, Florida' not found. Run location seeds."
    end
    
    cape_settlement = Settlement::BaseSettlement.find_by(name: "Cape Canaveral Spaceport")
    unless cape_settlement
      abort "FAIL Cape Canaveral Spaceport settlement not found. Run location seeds."
    end
    
    puts "  ✓ Launch site: #{cape_location.name}"
    puts "  ✓ Launch site celestial body: #{cape_location.celestial_body&.name}"
    puts "  ✓ Spaceport: #{cape_settlement.name}"
    
    # 3. Find or create GCC and USD accounts for LDC and AstroLift
    puts "\n3. Setting up financial accounts..."
    
    ldc = Organizations::BaseOrganization.find_by(name: 'Lunar Development Corporation')
    astrolift_org = Organizations::BaseOrganization.find_by(name: 'AstroLift')
    unless ldc && astrolift_org
      abort "FAIL LDC or AstroLift organization not found. Run seeds first."
    end
    
    gcc_currency = Financial::Currency.find_by(symbol: 'GCC')
    usd_currency = Financial::Currency.find_by(symbol: 'USD')
    unless gcc_currency && usd_currency
      abort "FAIL GCC or USD currency not found. Run seeds first."
    end
    
    ldc_gcc_account = Financial::Account.find_or_create_for_entity_and_currency(accountable_entity: ldc, currency: gcc_currency)
    ldc_usd_account = Financial::Account.find_or_create_for_entity_and_currency(accountable_entity: ldc, currency: usd_currency)
    astrolift_gcc_account = Financial::Account.find_or_create_for_entity_and_currency(accountable_entity: astrolift_org, currency: gcc_currency)
    astrolift_usd_account = Financial::Account.find_or_create_for_entity_and_currency(accountable_entity: astrolift_org, currency: usd_currency)
    
    # Seed accounts only if they have no prior transactions (test values)
    if ldc_gcc_account.transactions.none?
      ldc_gcc_account.deposit(100_000.00, "Initial Seed Fund")
      puts "  ✓ Seeded LDC GCC account: 100,000.00 GCC"
    end
    if ldc_usd_account.transactions.none?
      ldc_usd_account.deposit(50_000.00, "Initial Seed Fund")
      puts "  ✓ Seeded LDC USD account: 50,000.00 USD"
    end
    if astrolift_gcc_account.transactions.none?
      astrolift_gcc_account.deposit(10_000.00, "Initial Working Capital")
      puts "  ✓ Seeded AstroLift GCC account: 10,000.00 GCC"
    end
    if astrolift_usd_account.transactions.none?
      astrolift_usd_account.deposit(20_000.00, "Initial Working Capital")
      puts "  ✓ Seeded AstroLift USD account: 20,000.00 USD"
    end
    
    puts "  ✓ Launch site: #{cape_location.name}"
    puts "  ✓ Initial Balances:"
    puts "    - LDC GCC: #{ldc_gcc_account.balance.to_f.round(2)} GCC"
    puts "    - LDC USD: #{ldc_usd_account.balance.to_f.round(2)} USD"
    puts "    - AstroLift GCC: #{astrolift_gcc_account.balance.to_f.round(2)} GCC"
    puts "    - AstroLift USD: #{astrolift_usd_account.balance.to_f.round(2)} USD"
    
    # 4. Initialize TaskExecutionEngineV2
    puts "\n4. Initializing TaskExecutionEngineV2..."
    
    mission_id = profile['profile_id'] || 'hlt_prototype_demonstration'
    engine = AIManager::TaskExecutionEngineV2.new(mission_id)
    
    puts "  ✓ Engine initialized"
    
    # 5. Setup celestial bodies and locations
    puts "\n5. Setting up celestial bodies..."
    
    earth = CelestialBodies::CelestialBody.find_or_create_by!(name: 'Earth') do |e|
      e.identifier = 'EARTH-01'
      e.type = 'CelestialBodies::Planets::Rocky::TerrestrialPlanet'
      e.mass = 5.972e24
      e.size = 6371.0
      e.gravity = 9.807
    end
    
    luna = CelestialBodies::CelestialBody.find_or_create_by!(name: 'Luna') do |l|
      l.identifier = 'LUNA-01'
      l.type = 'CelestialBodies::Satellites::Moon'
      l.mass = 0.7342e23
      l.radius = 0.1737e7
      l.size = 0.2727e0
      l.gravity = 0.162e1
      l.orbital_period = 0.27322e2
      l.rotational_period = 0.27322e2
      l.density = 0.3344e1
      l.surface_temperature = 250.0
      l.geological_activity = true
      l.parent_celestial_body_id = earth.id
    end
    
    puts "  ✓ Earth: #{earth.identifier}"
    puts "  ✓ Luna: #{luna.identifier}"
    
    # 6. Create landing site on Luna
    puts "\n6. Creating landing site..."
    
    start_location = profile['start_location'] || {}
    site_coords = start_location['coordinates'] || { 'lat' => 14.1, 'lon' => -56.8 }
    site_name = start_location['site'] || "Marius Hills Lava Tube Entrance"
    
    landing_site = Location::CelestialLocation.find_or_create_by!(
      name: site_name.titleize,
      coordinates: "#{site_coords['lat']}°N #{site_coords['lon'].abs}°#{site_coords['lon'] >= 0 ? 'E' : 'W'}",
      celestial_body: luna
    )
    
    puts "  ✓ Landing site: #{landing_site.name}"
    puts "  ✓ Coordinates: #{landing_site.coordinates}"
    
    # 7. Keep AstroLift as craft owner (already loaded above)
    # No settlement creation here — step 9 handles landing-site settlement
    
    # 8. Create Heavy Lift Transport and load from manifest
    puts "\n6. Creating Heavy Lift Transport and loading cargo..."
    
    craft_config = manifest['craft']
    craft_lookup = Lookup::CraftLookupService.new
    
    begin
      craft_data = craft_lookup.find_craft(craft_config['id'])
    rescue => e
      puts "  ⚠ Craft lookup warning (using manifest data): #{e.message}"
      craft_data = craft_config
    end
    
    heavy_lift = Craft::Transport::HeavyLander.create!(
      name: "AstroLift-HLT-#{SecureRandom.hex(4)}",
      craft_name: craft_data['name'] || craft_config['name'],
      craft_type: craft_data['category'] || craft_config['id'],
      owner: astrolift_org,
      deployed: false,
      operational_data: craft_data || craft_config
    )
    heavy_lift.create_inventory! unless heavy_lift.inventory
    
    puts "  ✓ Craft: #{heavy_lift.name}"
    
    # 7. Install units from manifest
    puts "\n7. Installing units on craft..."
    
    unit_lookup = Lookup::UnitLookupService.new
    unit_count = 0
    
    (manifest['installed_units'] || []).each do |unit_config|
      begin
        unit_data = unit_lookup.find_unit(unit_config['id'])
      rescue => e
        puts "  ⚠ Unit lookup warning for #{unit_config['id']} (using manifest data): #{e.message}"
        unit_data = unit_config
      end
      
      unit_identifier = "#{unit_config['id'].upcase}_#{heavy_lift.name}_#{SecureRandom.hex(4)}"
      unit_obj = Units::BaseUnit.create!(
        name: unit_config['name'],
        unit_type: unit_config['id'],
        owner: astrolift_org,
        identifier: unit_identifier,
        operational_data: unit_data || unit_config
      )
      
      heavy_lift.install_unit(unit_obj)
      unit_count += 1
      puts "  ✓ Installed: #{unit_config['name']}"
    end
    
    # 8. Load stowed cargo into craft inventory
    puts "\n8. Loading stowed cargo..."
    
    cargo_count = 0
    cargo_inventory.each do |item_config|
      count = item_config['count'] || 1
      
      heavy_lift.inventory.items.create!(
        name: item_config['id'],
        amount: count,
        owner: astrolift_org,
        metadata: {
          'unit_type' => item_config['id'],
          'role' => item_config['role'],
          'task_affinity' => item_config['task_affinity'],
          'source_manifest' => manifest['manifest_id']
        }
      )
      
      cargo_count += count
      puts "  ✓ Loaded: #{count}x #{item_config['id']}"
    end
    
    # 10. Build, deploy satellite from lunar orbit after cargo is loaded
    puts "\n10. Building and deploying cargo satellite in lunar orbit..."
    
    craft_lookup = Lookup::CraftLookupService.new
    blueprint_lookup = Lookup::BlueprintLookupService.new
    
    begin
      craft_data = craft_lookup.find_craft('gcc_mining_comms_satellite_mk1')
      unless craft_data
        puts "  ✗ Craft lookup failed: gcc_mining_comms_satellite_mk1 not found"
        abort "FAIL craft data unavailable"
      end
      puts "  ✓ Found craft: gcc_mining_comms_satellite_mk1"
    rescue => e
      puts "  ✗ Craft lookup error: #{e.message}"
      abort "FAIL craft lookup failed"
    end
    
    begin
      blueprint = blueprint_lookup.find_blueprint('generic_satellite_mk1')
      unless blueprint
        puts "  ✗ Blueprint lookup failed: generic_satellite_mk1 not found"
        abort "FAIL blueprint data unavailable"
      end
      puts "  ✓ Found blueprint: generic_satellite_mk1"
    rescue => e
      puts "  ✗ Blueprint lookup error: #{e.message}"
      abort "FAIL blueprint lookup failed"
    end
    
    # Find or create lunar orbit location
    luna_orbit_location = Location::CelestialLocation.find_or_create_by!(
      name: 'Lunar Orbit',
      coordinates: '0.00°N 0.00°E'
    ) do |loc|
      loc.celestial_body = luna
    end
    luna_orbit_location.update!(celestial_body: luna) unless luna_orbit_location.celestial_body == luna
    
    satellite = Manufacturing::CraftFactory.build_from_blueprint(
      blueprint_id: 'generic_satellite_mk1',
      variant_data: { 'id' => 'gcc_mining_comms_satellite_mk1' },
      owner: ldc,
      location: luna_orbit_location
    )
    
    satellite.update!(
      craft_name: craft_data['name'] || 'GCC Mining Comm Satellite MK1',
      deployed: false
    )
    
    # Apply recommended fit from the manifest profile
    fit_data = craft_data['recommended_fit']
    abort "FAIL: No recommended_fit in craft_data for #{satellite.craft_name}" if fit_data.nil?
    result = FittingService.fit!(target: satellite, fit_data: fit_data, inventory: nil)
    if result.errors.any?
      result.errors.each { |msg| puts "  ✗ Fit error: #{msg}" }
      abort "FAIL: FittingService rejected the recommended fit for #{satellite.craft_name}"
    end
    satellite.reload
    
    # Debug: show units and modules already attached
    unit_list = satellite.base_units.map(&:name)
    puts "  - Units (#{satellite.base_units.count}): #{unit_list.join(', ')}"
    module_list = satellite.base_modules.map { |m| m.name }
    puts "  - Modules (#{satellite.base_modules.count}): #{module_list.join(', ')}"
    
    # Deploy in orbital configuration around Luna
    satellite.deploy('orbital', celestial_body: luna)
    
    puts "  ✓ Satellite built: #{satellite.name}"
    puts "  ✓ Craft name: #{satellite.craft_name}"
    puts "  ✓ Owner: #{satellite.owner&.name || 'LDC'}"
    puts "  ✓ Orbited body: #{luna.name}"
    puts "  ✓ Deployed: #{satellite.deployed}"
    
    # Remove the gcc_mining_comms_satellite_mk1 from HLT inventory since it's now deployed as satellite
    satellite_item = heavy_lift.inventory.items.find_by(name: 'gcc_mining_comms_satellite_mk1')
    if satellite_item
      if satellite_item.amount > 1
        satellite_item.amount -= 1
        satellite_item.save!
        puts "  ✓ Removed one gcc_mining_comms_satellite_mk1 from HLT inventory (remaining: #{satellite_item.amount})"
      else
        satellite_item.destroy!
        puts "  ✓ Destroyed gcc_mining_comms_satellite_mk1 from HLT inventory"
      end
    else
      puts "  ℹ gcc_mining_comms_satellite_mk1 not found in HLT inventory (already removed or different ID)"
    end
    

    # 8b. Calculate launch cargo mass from manifest inventory
    puts "\nLaunching Cargo Mass Calculation:"

    total_mass = 0.0
    lines_without_mass = []
    cargo_inventory.each do |item_config|
      id = item_config['id']
      count = item_config['count'] || 1

      if id == 'gcc_mining_comms_satellite_mk1'
        mass = satellite.calculate_mass
        source = 'satellite.calculate_mass'
      else
        data = Lookup::BlueprintLookupService.new.find_blueprint(id)
        data = nil unless data && data['id'] == id
        mass = data&.dig('physical_properties', 'empty_mass_kg') ||
               data&.dig('physical_properties', 'mass_kg')
        source = 'blueprint'

        if mass.nil?
          unit = Lookup::UnitLookupService.new.find_unit(id)
          unit = nil unless unit && unit['id'] == id
          mass = unit&.dig("physical_properties", "empty_mass_kg") || unit&.dig("physical_properties", "mass_kg")
          source = 'unit data'
        end
      end

      if mass.nil?
        puts "  NO MASS: #{id}"
        lines_without_mass << id
      else
        line_total = mass * count
        total_mass += line_total
        puts "  #{id}: count=#{count}, unit_kg=#{mass}, line_kg=#{line_total} [#{source}]"
      end
    end
    puts "\nTotal launch cargo mass: #{total_mass} kg"
    puts "Lines without mass data: #{lines_without_mass.length} (#{lines_without_mass.join(', ')})"

    puts "\nCharging launch cost:"
    abort "FAIL: cargo mass is incomplete, not charging" if lines_without_mass.any?
    abort "FAIL: LDC is not an NPC, cannot run a ledger balance" unless ldc.is_npc?

    # PROPOSED price per kg, from gcc_mining_sat_integration_production_2.rb
    launch_cost = (total_mass * 544.22).round(2)
    ldc_gcc_account.transfer_funds(launch_cost, astrolift_gcc_account, "HLT launch: cargo mass")
    Financial::VirtualLedgerService.record_transfer(
      from_account: ldc_gcc_account,
      to_account: astrolift_gcc_account,
      amount: launch_cost,
      currency: ldc_gcc_account.currency,
      description: "HLT launch: cargo mass"
    )
    puts "  Launch cost: #{launch_cost} GCC"
    puts "  LDC GCC balance: #{ldc_gcc_account.reload.balance.to_f.round(2)}"
    puts "  AstroLift GCC balance: #{astrolift_gcc_account.reload.balance.to_f.round(2)}"

    # 9. Land craft and transfer inventory to landing-site settlement
    puts "\n9. Landing craft and transferring cargo to settlement..."
    
    heavy_lift.update!(deployed: true)
    
    landing_settlement = Settlement::BaseSettlement.find_or_create_by!(name: "LDC Demonstrator Base") do |s|
      s.settlement_type = :base
      s.current_population = 0
      s.owner = ldc
      s.location = landing_site
    end
    landing_settlement.create_inventory! unless landing_settlement.inventory
    heavy_lift.update!(docked_at: landing_settlement)
    
    settlement_item_count = 0
    heavy_lift.inventory.items.each do |item|
      settlement_item = landing_settlement.inventory.items.find_by(name: item.name, owner: ldc)
      if settlement_item
        settlement_item.amount = item.amount
        settlement_item.metadata = item.metadata
        settlement_item.save!
      else
        settlement_item = landing_settlement.inventory.items.create!(
          name: item.name,
          amount: item.amount,
          owner: ldc,
          metadata: item.metadata
        )
      end
      settlement_item_count += 1
    end
    
    puts "  ✓ Craft landed at: #{landing_settlement.name}"
    puts "  ✓ Owner: #{landing_settlement.owner.name}"
    puts "  ✓ Transferred cargo to: #{settlement_item_count} items"
    
    # 10. Execute mission tasks via TaskExecutionEngineV2
    puts "\n10. Executing mission tasks..."
    
    # TaskExecutionEngineV2 loads mission_plan → phases → tasks
    # The intended demonstrator sequence includes:
    #   - Robot deployment
    #   - Comms relay activation
    #   - Landing-pad sintering is NOT implemented yet. The current direction is an
    #     RS-100 modular chassis with an optional microwave-sintering attachment;
    #     both require design and integration before that phase can be executed.
    
    task_count = 0
    begin
      while engine.send(:execute_next_task)
        task_count += 1
      end
    rescue => e
      $stderr.puts "#{e.class}: #{e.message}"
      $stderr.puts e.backtrace.take(10)
      exit 1
    end
    
    # Check for zero executed tasks
    if task_count.zero?
      $stderr.puts "No tasks executed."
      exit 1
    end
    
    puts "  ✓ Executed #{task_count} tasks"
    
    # 11. Final status report
    puts "\n=== DEMONSTRATOR MISSION STATUS ==="
    
    puts "\nCraft:"
    puts "  Name: #{heavy_lift.name}"
    puts "  Status: #{heavy_lift.deployed ? 'Landed' : 'In transit'}"
    puts "  Installed Units: #{unit_count}"
    
    puts "\nSettlement:"
    puts "  Name: #{landing_settlement.name}"
    puts "  Owner: #{landing_settlement.owner.name}"
    puts "  Location: #{landing_settlement.location.name}"
    puts "  Inventory Items: #{landing_settlement.inventory.items.count}"
    
    puts "\nInventory Summary:"
    landing_settlement.inventory.items.order(:name).limit(10).each do |item|
      puts "  - #{item.name}: #{item.amount}"
    end
    
    if landing_settlement.inventory.items.count > 10
      puts "  ... and #{landing_settlement.inventory.items.count - 10} more items"
    end
    
    puts "\n✓ Demonstrator Mission Complete!"
    puts "Profile: #{profile['profile_id']}"
    puts "Manifest: #{manifest['manifest_id']}"
  end
end
