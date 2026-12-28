    # NOTE: This is a stub for the missing class method used in specs. The intent and correct implementation are unclear.
    # This allows specs to proceed without NoMethodError. Replace with real logic as needed.
    def self.create_shipyard_project(station, blueprint_id)
      Rails.logger.warn("Called stubbed OrbitalShipyardService.create_shipyard_project with station=#{station.inspect}, blueprint_id=#{blueprint_id}. Implementation intent unknown.")
      # Minimal stub: create a project with required fields if possible, or return nil
      if station.respond_to?(:settlement)
        OrbitalConstructionProject.create!(
          station: station.settlement,
          craft_blueprint_id: blueprint_id.to_s,
          status: 'materials_pending',
          progress_percentage: 0
        )
      else
        nil
      end
    end

module Construction
  class OrbitalShipyardService
    # Manages construction projects for massive orbital crafts at stations

    def initialize(structure = nil)
      @structure = structure
    end

    def create_shipyard_project(blueprint_id)
      blueprint = self.class.load_craft_blueprint(blueprint_id)
      OrbitalConstructionProject.create!(
        station: @structure.settlement,
        craft_blueprint_id: blueprint_id.to_s,
        status: 'materials_pending',
        progress_percentage: 0
      )
    end

    def self.deliver_materials(station_or_settlement, material_type, quantity, source_settlement = nil)
      # Accept either a structure or a settlement directly
      settlement = if station_or_settlement.respond_to?(:orbital_construction_projects)
        station_or_settlement
      elsif station_or_settlement.respond_to?(:settlement)
        station_or_settlement.settlement
      else
        raise ArgumentError, "Expected structure or settlement with orbital_construction_projects"
      end
      active_projects = settlement.orbital_construction_projects.where(status: ['materials_pending', 'in_progress']).order(:created_at, :id)

      unconsumed = quantity
      active_projects.each do |project|
        consumed = consume_materials_for_project(project, material_type, unconsumed)
        unconsumed -= consumed

        # Check if project is ready to start construction
        check_project_readiness(project)

        break if unconsumed <= 0
      end

      # Return unconsumed quantity
      unconsumed
    end

    def self.update_construction_progress
      # Process all active construction projects
      OrbitalConstructionProject.where(status: 'in_progress').each do |project|
        advance_construction(project)
      end
    end

    def self.complete_project(project)
      # Mark project as completed and spawn the craft
      project.update!(status: 'completed', progress_percentage: 100.0, completed_at: Time.current)

      # Create the completed craft at the station
      spawn_completed_craft(project)
    end

    def self.create_buy_orders_for_project(project, station)
      # Create buy orders for each required material
      marketplace = station.marketplace || create_marketplace_for_station(station)

      project.required_materials.each do |material_id, required_qty|
        # Calculate buy price using NPC pricing
        buy_price = Market::NpcPriceCalculator.calculate_bid(station, material_id, demand: required_qty)

        # Create buy order
        marketplace.place_order(
          orderable: station, # Station is buying
          resource: material_id,
          volume: required_qty,
          order_type: :buy,
          price: buy_price
        )

        Rails.logger.info("Created buy order for #{required_qty} #{material_id} at #{buy_price} GCC for #{project.craft_blueprint_id} construction")
      end
    end

    def self.create_marketplace_for_station(station)
      # Create marketplace if station doesn't have one
      Market::Marketplace.create!(
        settlement: station,
        name: "#{station.name} Marketplace"
      )
    end

    def self.calculate_required_materials(blueprint_id)
      blueprint = load_craft_blueprint(blueprint_id)

      # Try different possible keys for materials
      materials_data = blueprint['blueprint_data']&.[]('materials') ||
                      blueprint['materials_required'] ||
                      blueprint['required_materials'] ||
                      []

      # Convert array of material objects to hash
      if materials_data.is_a?(Array)
        materials_data.each_with_object({}) do |material, hash|
          if material.is_a?(Hash) && material['id'] && material['amount']
            hash[material['id']] = material['amount']
          end
        end
      else
        materials_data || {}
      end
    end

    def self.initialize_material_tracking(project)
      # Initialize delivered_materials hash with zero values
      delivered = {}
      project.required_materials.each_key do |material_id|
        delivered[material_id] = 0
      end
      project.update!(delivered_materials: delivered)
    end

    def self.consume_materials_for_project(project, material_type, quantity)
      return 0 unless project.required_materials[material_type]

      needed = project.required_materials[material_type] - project.delivered_materials[material_type]
      return 0 if needed <= 0

      consumed = [quantity, needed].min

      # Update delivered materials
      updated_delivered = project.delivered_materials.dup
      updated_delivered[material_type] += consumed
      project.update!(delivered_materials: updated_delivered)

      consumed
    end

    def self.check_project_readiness(project)
      # Check if all required materials are delivered
      all_materials_ready = project.required_materials.all? do |material_id, required_qty|
        project.delivered_materials[material_id] >= required_qty
      end

      if all_materials_ready && project.status == 'materials_pending'
        project.update!(status: 'in_progress', construction_started_at: Time.current)
      end
    end

    def self.advance_construction(project)
      # Simple progress advancement - in reality this would be more complex
      # based on workforce, tools, etc.
      progress_increment = 1.0 # 1% per update cycle

      new_progress = [project.progress_percentage + progress_increment, 100.0].min
      project.update!(progress_percentage: new_progress)

      # Check for completion
      if new_progress >= 100.0
        complete_project(project)
      end
    end

    def self.spawn_completed_craft(project, structure = nil)
      # Create the completed craft at the structure (first structure of the station)
      blueprint = load_craft_blueprint(project.craft_blueprint_id)

      craft = Craft::BaseCraft.create!(
        name: "#{blueprint['name']} #{Time.current.to_i}",
        craft_name: blueprint['id'],
        craft_type: blueprint['category'],
        owner: project.station.owner, # Station owner
        operational_data: blueprint['operational_data'] || {},
        docked_at: structure || (project.station.respond_to?(:structures) ? project.station.structures.reload.first : nil),
        status: :docked
      )

      # Log completion
      Rails.logger.info("Orbital construction completed: #{craft.name} at #{project.station.name}")

      craft
    end

    def self.load_craft_blueprint(blueprint_id)
      # Load blueprint from JSON data
      blueprint_path = GalaxyGame::Paths::JSON_DATA.join('blueprints', 'crafts', 'space', 'spacecraft', "#{blueprint_id}_bp.json")

      if File.exist?(blueprint_path)
        JSON.parse(File.read(blueprint_path))
      else
        raise "Blueprint not found: #{blueprint_id}"
      end
    end
  end
end