# frozen_string_literal: true

# =============================================================================
# missions_v2:hlt_prototype_bootstrap
# =============================================================================
# PURPOSE
#   Development instrument: Cape → tracked HLT Prototype → sat release → land
#   → inventory seed → TaskExecutionEngineV2 surface deploy → AI Manager handoff.
#   Rake must EXIT after handoff. It is NOT the AI Manager operating script.
#
# BRANCH / STACK
#   Written against patterns on upgrade/rails-8.2 (WIP, rails ~> 8.1.4) and main.
#   Domain APIs: AIManager::TaskExecutionEngineV2, AIManager::Manager#advance_time.
#
# STATUS: SCAFFOLD — many steps are stubs or "BUILD" markers. Do not treat a
# green run of incomplete sections as mission success.
#
# AUTHORITY
#   Code > owner decisions / live wiki > frozen docs > chat logs.
#   See: 2026-12-13-HLT-PROTOTYPE-MISSION-V2-BOOTSTRAP-CAPABILITY-REVIEW.md
#        2026-12-13-NEEDS_REVIEW-HLT-PROTOTYPE-BOOTSTRAP-HANDOFF.md
#
# OUT OF SCOPE (do not expand this Rake into these)
#   Operational HLT Mk1, Luna precursors, PSR mining, L1/LEO depots,
#   Venus Mk2 / Titan Mk3, full Δv physics, AI training integration.
# =============================================================================

namespace :missions_v2 do
  desc "HLT Prototype bootstrap: Cape → V2 deploy → AI Manager handoff (scaffold)"
  task hlt_prototype_bootstrap: :environment do
    puts "=" * 72
    puts "missions_v2:hlt_prototype_bootstrap (SCAFFOLD)"
    puts "Rake is a test instrument — control hands off to AI Manager at end."
    puts "=" * 72

    # -------------------------------------------------------------------------
    # Tunables (owner / implementer)
    # -------------------------------------------------------------------------
    TARGET_BODY_ID     = "LUNA-01"
    EARTH_BODY_ID      = "EARTH-01"
    MANIFEST_REL_PATH  = ENV.fetch("HLT_PROTOTYPE_MANIFEST", "missions_v2/manifests/hlt_prototype_manifest_v2.json")
    MANAGER_TICKS      = Integer(ENV.fetch("HLT_BOOTSTRAP_MANAGER_TICKS", "3"))
    # BUILD: point at real craft OD/BP ids used on disk
    CRAFT_VARIANT_ID   = ENV.fetch("HLT_PROTOTYPE_CRAFT_ID", "heavy_lift_transport_prototype")
    # BUILD: sat blueprint / factory id used for GCC-comms demonstrator sat
    SAT_VARIANT_ID     = ENV.fetch("HLT_PROTOTYPE_SAT_ID", "gcc_comms_satellite") # placeholder name — resolve on disk

    errors = []

    # =========================================================================
    # PHASE 0 — Preconditions
    # EXISTS: Cape seed pattern (EARTH-01, Cape location, Cape Canaveral Spaceport)
    # BUILD: hard-fail if any missing; do not invent alternate Earth sites here
    # =========================================================================
    puts "\n--- Phase 0: Preconditions ---"

    earth = CelestialBodies::CelestialBody.find_by(identifier: EARTH_BODY_ID)
    luna  = CelestialBodies::CelestialBody.find_by(identifier: TARGET_BODY_ID)

    unless earth
      abort "FAIL Phase 0: #{EARTH_BODY_ID} not found. Seed Sol / Earth first."
    end
    unless luna
      abort "FAIL Phase 0: #{TARGET_BODY_ID} not found. Seed Luna first."
    end

    # EXISTS: seed creates Cape Canaveral + Spaceport — adjust finder to match seed names
    cape_location = Location::CelestialLocation.find_by(name: "Cape Canaveral") ||
                    Location::CelestialLocation.where(celestial_body: earth)
                                              .where("name ILIKE ?", "%Cape%Canaveral%")
                                              .first
    cape_settlement = Settlement::BaseSettlement.find_by(name: "Cape Canaveral Spaceport")

    unless cape_location && cape_settlement
      # BUILD: if finder drifts from seed, fix names here — do not silently create fake Cape
      abort "FAIL Phase 0: Cape Canaveral location/Spaceport missing. Run location seeds."
    end

    puts "OK  Earth=#{earth.identifier} Luna=#{luna.identifier}"
    puts "OK  Cape location=#{cape_location.name} settlement=#{cape_settlement.name}"

    # =========================================================================
    # PHASE 1 — Craft at Cape (tracked object)
    # EXISTS: craft models, inventory, OD/BP lookup patterns
    # BUILD:
    #   - Resolve Prototype craft BP/OD by CRAFT_VARIANT_ID
    #   - Create HeavyLander (or correct STI class) owned by AstroLift if required
    #   - Associate with Cape (location / dock / operational_data) — NEVER Luna
    #   - Load manifest cargo into craft inventory with metadata unit_type
    #   - Optional: install recommended_fit units if FittingService path is trusted
    #   - Set status grounded_cape (operational_data key until first-class enum exists)
    # =========================================================================
    puts "\n--- Phase 1: Craft at Cape ---"

    # BUILD: replace stub with real create + load
    hlt = nil
    begin
      # Example shape only — wire to real factories/services used in luna_mission / craft Rakes:
      #
      # hlt = Craft::HeavyLander.create!(
      #   name: "HLT Prototype #{Time.now.utc.strftime('%Y%m%d-%H%M%S')}",
      #   ...
      # )
      # hlt.update!(operational_data: (hlt.operational_data || {}).merge(
      #   "flight_status" => "grounded_cape",
      #   "origin" => "Cape Canaveral",
      #   "destination" => TARGET_BODY_ID
      # ))
      # load_manifest_into_craft!(hlt, manifest_hash)  # unit_type on each item
      #
      puts "BUILD: create HLT Prototype craft at Cape (variant=#{CRAFT_VARIANT_ID})"
      puts "BUILD: load manifest cargo from #{MANIFEST_REL_PATH} with metadata unit_type"
      puts "BUILD: set flight_status=grounded_cape"
      errors << "Phase 1 not implemented"
    rescue StandardError => e
      abort "FAIL Phase 1: #{e.class}: #{e.message}"
    end

    # =========================================================================
    # PHASE 2 — Flight spine + sat release
    # EXISTS: partial location/deploy flags; sat factory + deploy('orbital') patterns
    # BUILD:
    #   - Ordered status updates (in_transit → lunar_orbit → landing)
    #   - Optional: Game#advance_by_days or clock stub — label ASSUMPTION if used
    #   - Sat release: create sat craft, remove from HLT cargo, deploy orbital
    #   - Do NOT teleport HLT onto Luna via create!
    #   - Full Δv / propellant accounting is OUT OF SCOPE for first honest path
    # =========================================================================
    puts "\n--- Phase 2: Flight spine + sat release ---"

    # BUILD: status transitions
    puts "BUILD: set flight_status=in_transit (log origin/destination)"
    puts "BUILD: optional simplified time advance (document as ASSUMPTION)"
    puts "BUILD: set flight_status=lunar_orbit"
    puts "BUILD: release sat variant=#{SAT_VARIANT_ID} as separate orbital craft"
    puts "BUILD: set flight_status=landing then landed; associate with Luna settlement"
    errors << "Phase 2 not implemented"

    # =========================================================================
    # PHASE 3 — Land + settlement inventory seed
    # EXISTS: inventory transfer patterns in various Rakes; settlement models
    # BUILD:
    #   - Find or create NAMED Luna settlement (avoid silent V2 temp base only)
    #   - Transfer craft cargo → settlement inventory
    #   - Preserve metadata unit_type on every deployable line
    #   - Leave HLT as landed asset (do not destroy)
    # =========================================================================
    puts "\n--- Phase 3: Land + inventory seed ---"

    luna_settlement = nil
    begin
      # BUILD: prefer explicit settlement name/convention for demonstrator site
      # luna_settlement = Settlement::BaseSettlement.find_by(...) || create_demonstrator_settlement!(luna)
      puts "BUILD: resolve/create named Luna demonstrator settlement"
      puts "BUILD: transfer craft inventory → settlement inventory (unit_type)"
      errors << "Phase 3 not implemented"
    rescue StandardError => e
      abort "FAIL Phase 3: #{e.class}: #{e.message}"
    end

    # =========================================================================
    # PHASE 4 — TaskExecutionEngineV2 surface deploy
    # EXISTS: AIManager::TaskExecutionEngineV2
    #   engine = TaskExecutionEngineV2.new("LUNA-01", manifest_hash)
    #   effects: deploy_unit, connect_units, set_unit_state, ...
    # BUILD:
    #   - Load manifest Hash from MISSIONS path
    #   - Prefer explicit ordered task list (tasks_v2) over blind settle alone
    #   - Bind engine settlement to luna_settlement when API allows
    #   - Abort Rake if any required effect fails
    #   - Post-verify unit counts / connections (luna_mission style)
    # DO NOT:
    #   - Pass mission id as sole constructor arg
    #   - Call nonexistent execute_next_task
    #   - Rescue all errors and print Complete
    # =========================================================================
    puts "\n--- Phase 4: TaskExecutionEngineV2 deploy ---"

    begin
      # manifest_path = GalaxyGame::Paths::MISSIONS_PATH.join(MANIFEST_REL_PATH)
      # abort "FAIL Phase 4: manifest missing #{manifest_path}" unless File.exist?(manifest_path)
      # manifest_hash = JSON.parse(File.read(manifest_path))
      #
      # engine = AIManager::TaskExecutionEngineV2.new(TARGET_BODY_ID, manifest_hash)
      # BUILD: ensure engine.settlement == luna_settlement or re-bind
      #
      # BUILD: for each surface task in explicit list:
      #   ok = engine.execute_task(task_hash)  # or public equivalent
      #   abort "FAIL Phase 4: task #{id}" unless ok
      #
      # BUILD: verify_units!(luna_settlement, expected_ids)
      #
      puts "BUILD: load manifest #{MANIFEST_REL_PATH}"
      puts "BUILD: TaskExecutionEngineV2.new(#{TARGET_BODY_ID.inspect}, manifest_hash)"
      puts "BUILD: execute explicit surface deploy tasks; abort on failure"
      puts "BUILD: verify deployed units / connections"
      errors << "Phase 4 not implemented"
    rescue StandardError => e
      abort "FAIL Phase 4: #{e.class}: #{e.message}"
    end

    # =========================================================================
    # PHASE 5 — AI Manager handoff + exit
    # EXISTS: AIManager::Manager#initialize(target_entity:, system_orchestrator: nil)
    #         AIManager::Manager#advance_time
    # BUILD:
    #   - Mark settlement bootstrap complete (operational_data flag)
    #   - Optional SystemOrchestrator if stable on branch
    #   - MANAGER_TICKS × advance_time (smoke only)
    #   - Print settlement/unit summary and any strategy actions logged
    #   - Rake MUST end here — no infinite ops loop
    # =========================================================================
    puts "\n--- Phase 5: AI Manager handoff ---"

    begin
      # BUILD:
      # luna_settlement.update!(
      #   operational_data: (luna_settlement.operational_data || {}).merge(
      #     "hlt_prototype_bootstrap_complete" => true,
      #     "hlt_prototype_bootstrap_at" => Time.now.utc.iso8601
      #   )
      # )
      #
      # orchestrator = nil
      # if defined?(AIManager::SystemOrchestrator)
      #   orchestrator = AIManager::SystemOrchestrator.new # BUILD: correct ctor if different
      # end
      #
      # manager = AIManager::Manager.new(
      #   target_entity: luna_settlement,
      #   system_orchestrator: orchestrator
      # )
      #
      # MANAGER_TICKS.times do |i|
      #   puts "Manager tick #{i + 1}/#{MANAGER_TICKS}"
      #   manager.advance_time
      # end
      #
      puts "BUILD: flag bootstrap complete on Luna settlement"
      puts "BUILD: AIManager::Manager.new(target_entity: luna_settlement, ...)"
      puts "BUILD: advance_time × #{MANAGER_TICKS}"
      puts "BUILD: print ops summary (units, inventory, last actions if available)"
      errors << "Phase 5 not implemented"
    rescue StandardError => e
      abort "FAIL Phase 5: #{e.class}: #{e.message}"
    end

    # =========================================================================
    # Done — instrument ends
    # =========================================================================
    puts "\n" + "=" * 72
    if errors.any?
      puts "SCAFFOLD FINISHED WITH BUILD GAPS (expected until implemented):"
      errors.uniq.each { |e| puts "  - #{e}" }
      puts "Do not treat this as a successful demonstrator run."
      exit 1
    else
      puts "Bootstrap complete. Control handed to AI Manager patterns; Rake exiting."
      puts "Further ops: Admin / pre-player sim / Manager loop — not this Rake."
    end
    puts "=" * 72
  end
end
