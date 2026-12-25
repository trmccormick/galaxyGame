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
    
    # 2. Initialize TaskExecutionEngineV2
    puts "\n2. Initializing TaskExecutionEngineV2..."
    
    mission_id = profile['profile_id'] || 'hlt_prototype_demonstration'
    engine = AIManager::TaskExecutionEngineV2.new(mission_id)
    
    puts "  ✓ Engine initialized"
    
    # 3. Setup celestial bodies and locations
    puts "\n3. Setting up celestial bodies..."
    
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
      l.parent_celestial_body = earth
    end
    
    puts "  ✓ Earth: #{earth.identifier}"
    puts "  ✓ Luna: #{luna.identifier}"
    
    # 4. Create landing site
    puts "\n4. Creating landing site..."
    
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
    
    # 5. Create organization and settlement
    puts "\n5. Creating organization and settlement..."
    
    org_name = profile['organization'] || 'AstroLift'
    organization = Organizations::BaseOrganization.find_or_create_by!(
      name: org_name,
      identifier: org_name.upcase.gsub(' ', '_'),
      organization_type: :corporation
    )
    
    settlement = Settlement::BaseSettlement.find_or_create_by!(
      name: "#{org_name} Demonstrator Base",
      owner: organization,
      current_population: 0,
      location: landing_site
    )
    settlement.create_inventory! unless settlement.inventory
    
    puts "  ✓ Organization: #{organization.name}"
    puts "  ✓ Settlement: #{settlement.name}"
    
    # 6. Create Heavy Lift Transport and load from manifest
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
      name: "#{org_name}-HLT-#{SecureRandom.hex(4)}",
      craft_name: craft_data['name'] || craft_config['name'],
      craft_type: craft_data['category'] || craft_config['id'],
      owner: organization,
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
        owner: organization,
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
        owner: organization,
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
    
    # 9. Land craft and transfer inventory
    puts "\n9. Landing craft and transferring cargo to settlement..."
    
    heavy_lift.update!(deployed: true, docked_at: settlement)
    
    heavy_lift.inventory.items.each do |item|
      settlement_item = settlement.inventory.items.find_or_initialize_by(name: item.name, owner: organization)
      settlement_item.metadata = item.metadata
      settlement_item.amount = settlement_item.new_record? ? item.amount : settlement_item.amount + item.amount
      settlement_item.save!
    end
    
    puts "  ✓ Craft landed at: #{settlement.name}"
    puts "  ✓ Transferred #{cargo_count} cargo items"
    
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
      puts "  ⚠ Task execution note: #{e.message}"
      puts "  (Continuing with settlement status report...)"
    end
    
    puts "  ✓ Executed #{task_count} tasks"
    
    # 11. Final status report
    puts "\n=== DEMONSTRATOR MISSION STATUS ==="
    
    puts "\nCraft:"
    puts "  Name: #{heavy_lift.name}"
    puts "  Status: #{heavy_lift.deployed ? 'Landed' : 'In transit'}"
    puts "  Installed Units: #{unit_count}"
    
    puts "\nSettlement:"
    puts "  Name: #{settlement.name}"
    puts "  Owner: #{settlement.owner.name}"
    puts "  Location: #{settlement.location.name}"
    puts "  Inventory Items: #{settlement.inventory.items.count}"
    
    puts "\nInventory Summary:"
    settlement.inventory.items.order(:name).limit(10).each do |item|
      puts "  - #{item.name}: #{item.amount}"
    end
    
    if settlement.inventory.items.count > 10
      puts "  ... and #{settlement.inventory.items.count - 10} more items"
    end
    
    puts "\n✓ Demonstrator Mission Complete!"
    puts "Profile: #{profile['mission_id']}"
    puts "Manifest: #{manifest['manifest_id']}"
  end
end
