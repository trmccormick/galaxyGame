# Missions V2 — Current Plan and Intent

> **Status:** Owner-confirmed mission direction with draft-data reconciliation in progress  
> **Snapshot reviewed:** 2026-12-08  
> **Purpose:** Shared intent and handoff for mission planning, Claude's blueprint work, and EngineV2 alignment. This page describes intended outcomes; it does not certify that the current JSON or runtime implements them.

## Authority and reading order

Use this page together with the [Missions V2 guide index](../../../galaxy_game/data/json-data/missions_v2/guides/README.md) and its mission-family guides in `galaxy_game/data/json-data/missions_v2/guides/`. The guides are now checked in with the mission data.

- **Active wiki:** durable mission and system intent, including decisions and boundaries recorded here.
- **Mission guide:** human-readable objective, scope, relationships, and known conflicts for one mission or reusable mission family.
- **Profile:** identifies a mission objective/configuration and references its plan and manifest.
- **Mission plan:** organizes the mission's phases and dependencies.
- **Phase:** composes reusable task definitions for a segment of work.
- **Manifest:** describes cargo, hardware, materials, and consumables for the mission instance.
- **Reusable task catalog:** describes how an activity is carried out. The catalog is not the strategic authority that decides when or where the activity is appropriate.
- **EngineV2:** should resolve and execute the configured mission through the public mission interface. Rake is a test harness, not a second mission orchestrator.

Do not treat every phase or task as a separate mission. Do not assume that a JSON reference, phase filename, or README statement is correct merely because it exists. Where a draft conflicts with owner-confirmed wiki intent, record the conflict and reconcile the draft; do not bend the intended workflow to match stale data.


## Mission directory roles and scope (owner-confirmed 2026-12-25)

Keep these three data areas distinct; they have different origins, purposes, and scopes:

- **`missions/`** contains the original mission files across GalaxyGame. It is the broader original mission collection, not a Luna-only directory.
- **`missions/tasks_v2/`** is the first extraction of repeatable operations from mission work into a reusable JSON task library. Its intended scope is game-wide and world-agnostic, not Luna-only. The same generic task definitions are intended to support both Player and AI Manager use through their distinct decision, authorization, and assignment paths and a shared task-execution capability.
- **`missions_v2/`** contains the prepared, updated mission set currently being tested. The prepared set is Luna-focused; that does not make the reusable `missions/tasks_v2/` library Luna-specific.

The extraction in `missions/tasks_v2/` is an initial attempt, not proof that every original operation has been extracted, that every definition is complete, or that the execution engine fully supports it. Likewise, prepared mission files in `missions_v2/` do not establish that all their task references are discoverable or executable. Keep design intent, file presence, loader wiring, and tested persisted outcomes as separate evidence.

## Mission v1 carryover and generic task recovery

**Established direction (2026-12-08):** Existing missions v1 are a source of operational examples and reusable design knowledge for building out `missions/tasks_v2`. They are not a set of scripts that must be copied wholesale or converted one-for-one into new missions.

When reviewing a v1 mission or phase, classify useful work as one of the following:

- **Reusable task:** An operation is generic enough to become a repeatable task in the v2 task catalog.
- **Existing task refinement:** The v1 example can help tune a generic v2 task that has been carried over but is not yet fully tested.
- **World-specific configuration:** The operation is reusable, but its inputs, equipment, quantities, conditions, or sequence must be selected from the target world's/site's data.

Some generic tasks intended for v2 have not yet been carried over. Review them alongside each new mission rather than rebuilding their behavior as mission-specific logic. Preserve the distinction between demonstrated behavior and intended behavior: an old Rake demonstration may show a sequence, but does not prove that EngineV2 supports it through its public workflow.

The NPC base-deployment manifests are a concrete example of this approach. They began as the original Luna deployment work and evolved into a generic, world-agnostic settlement deployment plan. Luna is one adaptation; Mars could use the same underlying deployment intent with changes based on planetary/site data. Mission definitions should compose reusable tasks and configure them for the selected world rather than hardcode a separate settlement architecture for every planet. See [Generic Settlement Deployment](generic_settlement_deployment.md) for the three NPC manifest iterations, their common robot core, and the distinctions between the generic plan and Luna-derived cargo.


## Mission origin, destination, and supply context (owner-confirmed 2026-12-12)

Mission definitions should remain reusable wherever the objective and work can be shared. Do not make a generic mission specific to Earth, Luna, one launch site, or one supply network merely because the first concrete example uses those things. Separate the reusable objective from the context used to configure an individual execution.

Keep these concepts distinct:

- **Mission definition:** the reusable objective, required capabilities, and general work to be performed.
- **Destination:** the place or world where the mission's work is intended to happen. Destination-specific environmental conditions, resources, and infrastructure affect how the mission is configured.
- **Origin / execution starting location:** where a particular mission execution begins. This may be explicitly specified for a demonstrator or supplied when a reusable mission is configured. It is not necessarily the source of every material or item used by the mission.
- **Supply sources:** the locations from which equipment, materials, and consumables can be obtained. A mission may have one starting location and multiple supply sources.
- **Runtime configuration:** the player or AI Manager's configuration of a reusable mission for the current world, destination, available infrastructure, equipment, and supply network. This may determine the actual origin, destination details, and manifest.

An origin recorded in a profile, where appropriate, should be treated as an optional default or explicit scenario setting—not a mandatory property of every reusable mission and not a restriction that prevents a configured execution from using another valid starting location. A generic mission may leave its origin and other operational details unresolved until the player or AI Manager configures an execution. Do not force every possible origin, destination, or supply source into the reusable mission definition. The exact division of these fields between profile, plan, and runtime configuration remains subject to the template and EngineV2 review.

### Initial Earth/Luna source relationship

The initial Earth/Luna economy is a special starting configuration, not a universal rule for all future missions:

- Earth is the original industrial, equipment, and supply source. Earth-side launch infrastructure and its expansion are managed by the AI Manager; the player does not develop Earth's launch infrastructure.
- Luna is the first major off-world development. It initially depends on Earth imports and support, then becomes an additional source of locally produced materials and capabilities as its infrastructure comes online.
- The HLT Prototype is a specific demonstrator and may explicitly identify Cape Canaveral as its Earth-side origin. That scenario must not become a hardcoded origin rule for generic NPC or player missions.
- As the simulation expands beyond the initial Earth/Luna setup, valid origins and supply sources may include orbital depots, stations, settlements, shipyards, and other suitable infrastructure. Availability and capability—not a universal Earth-origin assumption—determine what can be used.

### Reusable mission example: the two identical depots

The planned LEO and L1 depots are a useful acceptance example for the generic mission architecture. They have the same intended depot design/capability, but their construction executions have different destinations and supply contexts:

- **Both depots:** Luna supplies the bulk materials; Earth supplies refined electronics, components, units, and other equipment that Luna does not yet manufacture or provide for this construction package. The same supply division applies to both depot builds.
- **Different destinations, same construction intent:** one depot is placed in near-LEO and the other at L1. Their destination-specific delivery and execution arrangements may differ, but neither depot has a different core design or a different assumed material-source split.

The reusable depot-construction objective and its core design should not be duplicated or changed merely because the destination differs. Each configured execution must account for its destination, available infrastructure, required manifest, and the shared multi-source supply arrangement. Its physical execution starting point is a separate question: a construction mission may begin at one location while receiving materials from more than one location.

This supply arrangement depends on Luna having established the required bulk-material production and transport capabilities before it contributes to either build. Earth remains the source for refined electronics, components, units, and other items not supplied by Luna. Do not interpret the near-LEO depot as Earth-only supplied or the L1 depot as uniquely receiving Luna materials.

### Template and runtime implications

The V2 template review should determine the smallest backward-compatible way to express these distinctions without making optional context mandatory or prematurely fixing every field's location in the schema. In particular:

- Do not conflate origin with a phase's launch-window departure or with the origin of all cargo.
- Do not conflate destination with the place where a mission's equipment is staged.
- Do not conflate a mission's execution starting location with its material supply sources.
- Do not hardcode Cape Canaveral, Earth, or Luna into generic NPC deployment or harvesting definitions.
- Preserve the ability to reuse one mission definition for different destinations and supply networks, with the player or AI Manager supplying configuration details later.
- Keep the HLT Prototype as a specific configured demonstrator; use generic NPC deployment missions and the two-depot example to validate reusability and contextual configuration.

A profile being loaded as a Hash and retaining an additional field does not prove that EngineV2 resolves or uses that field. Review separately whether the engine and public execution path load, resolve, validate, and act on configured origin, destination, and supply context. Rake remains a test harness; it must not become a second mission orchestrator or hide missing engine behavior with mission-specific setup.

## Initial hardware and current-technology baseline

Initial settlement, spacecraft, and mission hardware should be grounded in systems that exist today, have flown, have been demonstrated, or are achievable through credible engineering using current technology. Use the ISS, operational spacecraft, launch vehicles, robotic missions, lunar-prospecting programs, and terrestrial industrial equipment as real-world references for functions, interfaces, crew demand, consumables, processing steps, and support requirements.

The ISS is a useful reference for an ISS-sized initial crew and for life-support architecture (water recovery, oxygen generation, CO₂ capture, Sabatier processing, atmosphere management, and related storage and controls). It is not a complete Luna colony blueprint: lunar resources, surface power, local processing, larger inventories, and different logistics change the supply model. Other real spacecraft and missions should similarly inform craft systems, landers, rovers, communications, power, thermal control, robotics, cargo handling, and propulsion.

Adapt proven components and processes to Luna's environment and resource flows rather than copying Earth-orbit operations unchanged. Distinguish flight-proven hardware, ground-demonstrated or operational industrial technology, and credible adaptations that still require integration or qualification. Do not silently present speculative technology, unproven performance, or invented capabilities as available baseline hardware. Advanced concepts can remain future options, but the initial settlement and its first missions should not depend on them when a current-technology approach is plausible.

Use these references to establish realistic system functions and supply needs before assigning quantities. Crew demand, process yields, power, storage, losses, maintenance, and equipment capacity must be supported by suitable sources, blueprint data, or explicit estimates; do not invent precise values merely because a real-world analogue exists.

Technology progression expands the available hardware market; it does not automatically obsolete older designs. Fleets should naturally contain multiple generations and combinations of craft. Operators may retain older vehicles because they are already owned, paid off, serviceable, and cheaper to maintain than replace. Newer craft should be adopted when their performance, capacity, reliability, operating-cost savings, or new capabilities justify the acquisition and transition costs. Fleet decisions should reflect lifecycle economics and mission suitability, not an automatic upgrade to the newest technology tier.

Launch providers and other NPC corporations are not restricted to one vehicle family or a single generation of hardware. AstroLift, for example, may operate a combination of available craft and technologies as its fleet and business develop; it may also provide launch services for other organizations' vehicles. Do not assume every AstroLift mission uses an HLT or that one provider's identity requires a single standardized vehicle. Different manufacturers, providers, and operators can select, own, maintain, lease, or use hardware according to their roles and economics.

## Common hardware operation model (owner-confirmed 2026-12-09)

Ground units operate on the planetary strategic surface map. Their work changes site progress and location inventory/stockpile quantities at an abstract game scale; the simulation does not follow individual buckets, loads, or particles. This covers survey, site preparation, terrain development, material handling, and feeding local processing equipment.

Spacecraft primarily operate in space and move cargo/resources between orbital locations, stations, and planetary destinations. When docked at a station or landed on a landing pad, they can interact with that location's infrastructure and inventory, subject to their capabilities and available connections.

Use one common resource model across these contexts: hardware performs configured operations where it is located; harvesting collects material into inventory; processing consumes inputs and produces outputs; and source, destination, route, throughput, power, heat, and operating constraints determine the result. Ground versus space is an operating context, not a reason to track physical material movement or create name-specific systems. HLT is a game-world craft family, not a code-level engine dependency.

This is the intended gameplay contract. The 2026-12-09 focused RH/runtime trace found gaps between this intent and current craft/unit execution paths; see [Unit & Manufacturing Blueprints](../engineering/unit_and_manufacturing_blueprints.md) and the separate project review process. Do not treat the intended operations as implemented merely because they are documented.

## Development and validation sequence

Mission development is not one large serial chain. StarSim stabilization (Phase 01) and mission JSON/data preparation (Phase 02) can proceed in parallel. The HLT Prototype is the Phase 03 prototype launch and next integrated mission demonstration: it exercises a limited delivery/deployment scenario and validates selected surface operations. It is distinct from the operational HLT Mk1 and from the full Luna precursor program. The prototype is not a project-wide “Phase 0” and should not inherit stale Phase 0 timing or payload assumptions from older README material.

The next Rake demonstration should test the intended EngineV2 contract. It should select one or more profiles, provide only legitimate external test-world setup, initialize EngineV2, call the public mission-execution interface, and report structured outcomes. It must not duplicate profile/plan/phase/task loading, invent its own dependency scheduler, hardcode Luna phase order, seed mission inventory as generic engine behavior, mutate engine internals, or call private `execute_task` methods.

## Current mission progression

### Luna settlement establishment

| Mission | Intended role | Current data |
|---|---|---|
| HLT Prototype Demonstration | Limited early demonstration: small GCC-mining/communications satellite, selected landing/deployment support, optional landing-pad preparation, and site validation | Profile, plan, manifest, phases, and example tasks present |
| Precursor Landing 1 | Uncrewed initial power/comms, regolith handling, ISRU equipment, gas separation, and initial storage | Profile, plan, manifest, and shared phases present; profile currently lacks its manifest reference |
| Precursor Landing 2 | Uncrewed lava-tube survey/access, habitat and sealing infrastructure, life-support support, and continued robotic development | Profile, plan, manifest, and shared phases present |
| First Human Mission | First crew arrival; expanded habitat and support; begins PSR ice mining with the required equipment and support systems | Profile, plan, manifest, and shared phases present |

The reference settlement site is Marius Hills Skylight, Luna (14.1°N, 58.2°W), using a suitable lava tube represented by `Structures::LavaTube`. The intended settlement is developed inside the lava tube with inflatable modules and surface support. Site dimensions and quantities must come from site data and reviewed equipment definitions.

**Timing rules:**

- The two uncrewed precursor landings prepare the settlement for people; they do not start PSR ice mining. Early TEU/PVE operations provide separate streams: TEU processing may make some H₂ available and PVE provides O₂ from regolith processing; imported H₂ can supplement hydrogen. An ISS-style Sabatier loop combines electrolysis-derived H₂ with captured CO₂ (such as crew respiration) to produce H₂O and CH₄. The water is recovered, purified, and returned to electrolysis; methane is a byproduct. This is not methane combustion for power generation and is not PSR ice mining.
- The First Human Mission marks the start of dedicated PSR ice-mining operations. It must deliver the miners and supporting power, handling, processing, storage, and safety systems needed to begin. PSR ice is the planned scalable water source for sustained H₂/O₂ production; early TEU/PVE H₂ and PVE O₂, imported H₂ with local O₂, and Sabatier recovery of water from captured CO₂ are distinct water-support pathways.
- Robotic sealing, construction, logistics, and industrial work continue after crew arrival.
- Early N₂ and CH₄ are imported from Earth. The early settlement must not depend on Venus or Titan deliveries.
- Early TEU/PVE operations may provide some H₂ from TEU and O₂ from PVE; imported H₂ can supplement the hydrogen supply. An ISS-style Sabatier loop uses H₂ from water electrolysis and captured CO₂ (such as crew respiration) to produce water and methane. The water is purified and returned to electrolysis; methane is a byproduct that may be vented or routed to another use only if compatible hardware exists. This is a water-recovery loop, not methane combustion for power generation. Its throughput depends on CO₂ capture, hydrogen, power, and equipment. Dedicated PSR ice mining begins with the First Human Mission and is the planned scalable water source for sustained H₂/O₂ production.
- Small-scale Sabatier methane synthesis is an available operational option when CO₂ and H₂ are present (CO₂ + 4H₂ → CH₄ + 2H₂O); it is not a new technology gate that must wait for Venus or a later mission. Larger sustained production can scale with feedstock and infrastructure. Methane can also be imported for craft or settlement use, or consumed with O₂ in optional power generation. The AI Manager chooses among import, local production, storage, and consumption based on available inventory, feedstocks, power, oxygen balance, demand, and cost; these are options, not a fixed mission sequence. Methane production must route its CH₄ output into storage/inventory or another valid destination rather than discard it. H₂ is a feedstock for both hydrolox and, later, Sabatier methane production.

The older `luna_base_profile_v2` and `precursor_mission_profile_v1` currently point to the same combined `luna_precursor_mission_plan_v2` and `lunar_precursor_manifest_v2`. Treat these as a legacy/composite validation path pending reconciliation, not as two extra independent missions and not as the authority for the split Landing 1 / Landing 2 / Human Mission sequence.

### Luna supplies and propellant

| Mission | Intended role | Timing / dependency |
|---|---|---|
| Luna Landing Tanker | Deliver initial Earth-origin methane and establish compatible surface storage/transfer support | After the first crew mission in the current plan; imports bridge the period before local production |
| Luna Hydrolox Production | Convert available water-derived H₂/O₂ (with sustained bulk feedstock from PSR ice mining) into propellant-grade LH₂/LOX with conditioning, cryogenic storage, and transfer | After PSR mining can provide feedstock |
| Luna Supplies + Methane Production | Deliver/install Sabatier and supporting processing equipment; later produce CH₄ from CO₂ + PSR-derived H₂ | Full production requires both carbon feedstock and H₂; installation may precede feedstock readiness |
| Earth Tanker Contingency | On-demand imported methane when local production/reserves cannot meet demand | Triggered by AI Manager supply/demand and cost assessment, not a fixed recurring schedule |

Keep the two propellant systems distinct:

- **Hydrolox (LH₂/LOX):** produced from PSR-water-derived H₂/O₂ for suitable Luna-built transport supporting material delivery toward L1, together with mass-driver infrastructure.
- **Methane (CH₄):** later produced at Luna from Venus-derived CO₂ and PSR-derived H₂ for compatible HLT and other craft. Earth imports cover shortfalls.

**Current Luna Hydrolox facility package (2026-12-08 review):** Qwen prepared a Luna-specific manifest, profile, and mission plan as local operational JSON. The reviewed manifest contains eight required-hardware entries: seven new cryogenic equipment IDs and the existing `regolith_harvester_rover`. It also lists five on-Luna structural assets (foundation, two printed tank shells, 50 I-beam supports, cryogenic plumbing infrastructure, and four radiator panels) plus six consumable categories. The design separates imported cryogenic processing/conditioning equipment from infrastructure intended to be fabricated or assembled on Luna. This is an appropriate current Luna implementation; generalizing the facility for Mars or other worlds is longer-term mission-system tuning, not a prerequisite for this Luna package.

The seven equipment IDs needing blueprint definitions are: `cryogenic_liquefaction_unit_mk1`, `cryogenic_conditioner_mk1`, `heat_exchanger_compressor_assembly_mk1`, `cryo_isolation_valve_manifold_mk1`, `cryo_control_electronics_mk1`, `cryo_transfer_plumbing_fittings_mk1`, and `cryogenic_storage_tank_assembly_mk1`. The existing regolith harvester reference should still be checked against its current blueprint and task definition. The uploaded manifest was reviewed; the profile was not available in the current file set for an independent cross-check.

The supplied mission plan contains nine phases. Its duration metadata needs reconciliation before the schedule is treated as reliable: the listed phase durations sum to 118 days, while the metadata says approximately 117 days. The explicit dependency graph's longest path is 72 days (site preparation → conditioner setup → valve manifold installation → plumbing integration → system testing → mission validation), not the stated approximately 92 days. The graph also does not explicitly make `cryogenic_liquefaction_deployment` a prerequisite of plumbing integration or system testing, even though the phase notes describe liquefaction as part of the production chain. Reconcile the DAG, phase dependencies, and reported critical path against the intended work. This is a plan-review finding, not an instruction to redesign the facility or change its JSON here.

Luna-built transports and mass drivers are delivery capabilities. They do not construct orbital depots or shipyards. HLT and other cargo craft deliver materials; delivery does not make them construction craft.

### Cislunar infrastructure

The strategic milestone order is:

1. L1 Depot.
2. A separate near-LEO Depot with the same core capability/capacity but independent inventory, demand, prices, and operations.
3. L1 shipyards.

Luna production, cargo preparation, remote harvesting, and other independent work can continue concurrently wherever dependencies and resources allow.

**Zenith Orbital is the intended builder of the depots and shipyards.** It may use different specialized construction ships for different jobs. Luna transports and mass drivers deliver Luna-produced bulk materials; Earth supplies advanced or unavailable equipment and components. Do not hard-code a single ship family as the construction vehicle.

The current snapshot contains an initial L1 Shipyard profile, plan, manifest, and three phases. The profile assumes both depots already exist and explicitly excludes building them. The snapshot contains no dedicated L1 Depot or near-LEO Depot profile/plan yet; these are required strategic milestones whose mission definitions remain to be authored/reconciled.

The follow-on L1 Asteroid Tug Construction draft is for building a smaller-body tug at the completed shipyard. Its intended capability is asteroid relocation and stationkeeping only; it is not the vehicle for moving or hollowing Phobos or Deimos. Larger-body relocation belongs to the separate Atlas/Moon Mover concept. The tug is not a depot, shipyard, cycler, or Atlas construction mission.

### Remote harvesting

HLT Mk2 and Mk3 are separate craft fits within a reusable harvesting mission pattern.

- **HLT Mk2 / Venus:** introduced after Luna habitation and the start of PSR mining, while Luna development continues. It delivers CO₂ and some supplemental N₂ to Luna. Its timing is not gated on completion of the L1 Depot. Venus CO₂ plus PSR-derived H₂ supports later full-scale lunar methane production.
- **Venus Harvest Routine:** persistent repeatable Mk2 operations after the initial deployment/qualification. The craft harvests, processes/stores cargo, delivers, unloads, refuels/services/inspects, and repeats.
- **HLT Mk3 / Titan:** later program after the L1 shipyard milestone as the strategic focus shifts toward Earth-led expansion. Titan provides hydrocarbons and N₂. The deployment/first-craft validation plan is separate from the fleet operations plan.
- **Earth Tanker Contingency:** remains a fallback if local methane output and inventory are insufficient.

The generic harvesting workflow must independently configure **launch point**, **harvest destination/site**, and **return/delivery point**. Launch and delivery points may differ. World/site composition determines available resources; the craft fit determines processing, storage, propulsion, thermal/boiloff, docking/landing, endurance, and autonomy. Do not make one profile per planet when the objective/workflow is the same, but do not assume a Venus fit is suitable for Titan.

Routine turnaround occurs at a delivery depot: unload, exchange resources, refuel as needed, robotic inspection, and minor service. Major repairs, upgrades, or refits belong at a shipyard. A persistent harvester does not return to its original launch facility after every cycle.

## Current snapshot reconciliation findings

The local 2026-12-08 snapshot is a useful planning set, not a fully reconciled runtime package. The following findings should guide review:

1. **Combined Luna plan is stale against current intent.** `luna_precursor_mission_plan_v2` still puts PSR ice mining before the first human mission and includes an early `l1_leo_supply` phase. Reconcile it against the split Landing 1 / Landing 2 / Human Mission guides; do not preserve the old order just to satisfy the combined profile.
2. **Duplicate/overlapping Luna profile references.** `luna_base_profile_v2` and `precursor_mission_profile_v1` share the same combined plan and manifest. Decide whether the combined path remains a compatibility/test fixture or is retired after the split missions are established.
3. **Landing 1 manifest mismatch.** `lunar_precursor_landing_1_profile_v2` has a `manifest_ref`, but it points to `lunar_precursor_landing_1_manifest_v2.json` while the archive contains `luna_precursor_landing_1_manifest_v2.json`. The profile/plan also include habitat-module deployment, but the manifest's listed hardware does not include habitat modules. Reconcile both the filename and the scope/contents.
4. **Methane/Venus circular dependency.** The methane-production plan describes Venus CO₂ as feedstock, while the Venus Mk2 plan currently depends on `luna_supplies_methane_production_complete`. Separate equipment installation/readiness from methane-production commissioning; the latter requires both CO₂ and H₂.
5. **Venus routine duration conflict.** The routine plan describes a roughly 90–120 day cycle but includes a 150-day Venus-to-Luna transit phase. Reconcile the route and timing basis; do not silently accept both as the same full-cycle duration.
6. **HLT Mk3 missing phase references.** The deployment plan references four phase files absent from the snapshot (`mk3_assembly_v2`, `mk3_system_testing_v2`, `first_titan_transit_v2`, `cargo_validation_v2`). The operations plan references four absent files (`titan_transit_outbound_v2`, `titan_atmospheric_harvest_v2`, `titan_transit_return_v2`, `luna_cargo_delivery_v2`). Map to the existing reusable task catalog before creating replacement tasks.
7. **L1 tug draft format.** The tug profile/plan use a different draft structure from the other V2 profile/plan pairs. The profile carries phase data but has no common `mission_plan_ref` or `manifest_ref`; the separate plan has a phase sequence but no phase objects. Treat this as a draft requiring template/loader reconciliation, not as a validated EngineV2 package.
8. **Depot mission coverage.** No L1 Depot or near-LEO Depot profile/plan is present in the snapshot, despite their fixed strategic order before shipyards.
9. **Shared phase names are not proof of semantic fit.** Hydrolox, tanker, methane, and harvest plans reuse broad phase files such as `power_comms`, `gas_processing`, `initial_hlt_landings`, and `luna_isru_production`. Verify the underlying task effects and inputs against the guide intent.
10. **Task subset versus catalog.** `missions_v2/tasks/` and `task_index/all_tasks.json` in the snapshot are a selected test subset, not the full reusable `missions/tasks_v2` catalog. Search the full catalog before identifying a genuinely missing task or authoring duplicates.

## Additional profile/plan conflicts confirmed during package review

The following are concrete data-level conflicts visible in the current profile/plan/manifest files. They should be corrected in the structured package only after the mission identity and intended behavior in the guides are accepted.

11. **HLT Prototype profile still identifies itself as Phase 0 and an HLT Mk1.** `hlt_prototype_demonstration_profile_v2.json` uses the name “Phase 0 Landing Site Preparation,” sets `craft_id` to `hlt_prototype_mk1`, and includes a fixed `payload_capacity_kg: 800`. This conflicts with the current project sequence: the prototype is the Phase 03 prototype launch and is not HLT Mk1. Reconcile the profile identity and remove or validate the stale capacity assumption against the actual prototype blueprint. The prototype remains a bounded demonstration, not a full precursor mission.
12. **The Luna profile is still a composite timeline.** `luna_base_profile_v2.json` describes a “Phase 1” scope but includes success conditions and timeline entries for PSR mining, habitat delivery, and later phases. Its own description points to `precursor_mission_profile_v1` for the rest of the mission, while both profiles reference the same combined plan and manifest. This reinforces that the two profiles are not clean independent mission packages.
13. **Titan operations are not yet expressed as the generic configured harvest loop.** `hlt_mk3_operations_mission_plan_v2.json` hardcodes Luna as the outbound origin and return/delivery location, assumes Luna LOX refueling, and describes direct/cycler transit in phase notes. The reusable harvesting contract requires launch point, harvest destination, and delivery point to be independently configured. Preserve Titan as the current example deployment, but move route and receiving-point choices into mission context/configuration where the engine supports them.
14. **Titan resource assumptions need blueprint/world-data validation.** The operations plan describes methane and nitrogen extraction and use of harvested methane with stored LOX for propulsion. Confirm the actual Titan resource composition, Mk3 processing capability, cargo allocation, propellant reserves, and receiving-facility capability against world/site data and the craft blueprint. Do not treat plan prose or illustrative rates as verified specifications.
15. **Venus and Titan deployment/operations must remain separate from the reusable mission family.** Deployment/qualification establishes the craft and operating location; the repeatable operations plan executes harvest, process/store, delivery, unload, routine service, and repeat. Do not make the repeatable operations profile rebuild or redeploy the harvester every cycle.

### Recommended reconciliation order

1. Separate the Luna settlement packages according to Precursor Landing 1, Precursor Landing 2, and First Human Mission; remove the old PSR-before-crew ordering from the active path.
2. Correct the HLT Prototype profile identity and stale Phase 0/Mk1/payload assumptions.
3. Resolve the Venus CO₂ ↔ Luna methane commissioning dependency and reconcile the Venus routine cycle duration against its route.
4. Refactor the Titan operations configuration so launch, harvest, and delivery locations are independent; validate craft/resource assumptions.
5. Author the missing L1 and near-LEO Depot mission packages before treating the L1 Shipyard package as dispatch-ready.
6. After intent and data references are coherent, compare the templates and EngineV2 public interface against the package shape. Record code gaps as focused implementation tasks rather than embedding workarounds in Rake.

### Luna split-package findings

The separate Landing 1 and Landing 2 plans are a better starting point for the intended split than the old composite precursor plan, but they are not yet cleanly aligned:

- **Landing 1 includes habitat placement.** Its `habitat_module_deployment` phase uses `inflatable_habitat_placement_v2`. This belongs to Landing 2's lava-tube/habitat preparation scope unless a deliberately limited first-landing habitat delivery is explicitly confirmed.
- **Landing 2 includes PSR mining.** Its `water_extraction_setup` phase references `psr_ice_mining_v2`. This must not start mining before the First Human Mission. Landing 2 may survey the PSR, prepare access, and stage interfaces/equipment, but actual ice extraction starts with the crew mission.
- **Landing 2 appears to overstate pre-crew sealing.** Its `airlock_sealing` notes say the lava-tube entrance is pressurized and sealed. Crew readiness must depend on a safe initial occupied habitat area, not completion/pressurization of the entire tube. Robots continue sealing and developing the larger protected volume after crew arrival.
- **Landing 1's tank-farm phase uses a broad gas-processing phase reference.** Verify the actual task effects establish the intended first-landing storage/buffering and gas-separation capability; phase names alone do not prove operational behavior.

These are phase assignment/scope corrections, not a reason to add more mission identities. Reuse or split task definitions only after checking the actual task effects and full reusable catalog. The mission guide records the approved boundary; the current JSON remains draft data until reconciled.

**Landing 1 target scope:** initial power/comms, regolith handling, TEU/PVE and gas-separation foundation, initial storage/buffering, robotic site operations and validation.

**Landing 2 target scope:** lava-tube survey/access, habitat module placement, initial occupied-area preparation, life-support integration, sealing/airlock preparation, robotic construction capability. No PSR ice mining operation.

**First Human Mission target scope:** crew arrival and commencement of PSR ice mining with the required extraction, power, handling, processing, storage, safety, and logistics support. It also establishes the initial occupied habitat as safe and operational while robotic construction continues.

## EngineV2 and Rake boundary

The latest `luna_mission(1).rake` is useful evidence of desired Luna test outcomes, but it manually performs much of the work that EngineV2 should own: selecting/loading the profile, resolving plan/phase/task files, imposing phase order, preparing manifest inventory, applying fallbacks, mutating engine state, and invoking a private task executor. It therefore does not demonstrate that the public EngineV2 mission workflow works end-to-end.

The intended boundary is:

`Rake test harness → EngineV2 public mission interface → profile/target context → plan → phases → reusable tasks → game systems → structured results`

Rake may establish external test-world conditions and report results. It must not become the generic profile loader, mission planner, dependency scheduler, or task executor. Do not copy Luna-specific staging, hardcoded order, fallback maps, direct instance-variable mutation, or private method calls into the generic engine.

## Handoff guidance for Claude

1. Read this page and the local mission guides before tuning mission JSON.
2. Treat owner-confirmed wiki intent as the design source; treat the supplied JSON as drafts that need reconciliation.
3. Review each profile, plan, manifest, phase, and task reference as a connected package. Keep mission identity distinct from reusable phases/tasks.
4. Match intended work to the full reusable task catalog before creating new task definitions.
5. If mission intent is unclear, update the guide/wiki first. If the template cannot express approved intent, correct the template. If the template is right but code cannot execute it, create a focused implementation task.
6. Keep detailed hardware specifications with the active blueprint/operational-data work. Do not invent missing mass, payload, throughput, performance, cost, or schedule values.
7. Keep the next Rake harness thin and test the public EngineV2 contract. Do not treat the current Rake's private orchestration as the desired engine architecture.

## Related design pages

- [Lunar ISRU and Remote Gas Operations](lunar_isru_and_remote_gas_operations.md)
- [Atmospheric Harvesting](../infrastructure/atmospheric_harvesting.md)
- [Pre-Player Era Logistics and Station Construction Pipeline](../infrastructure/pre_player_era_logistics_station_construction_pipeline.md)
- [Unit and Manufacturing Blueprints](../engineering/unit_and_manufacturing_blueprints.md)
- [AI Manager](../services/ai_manager.md)
- [HLT Prototype Demonstration](../engineering/hlt_prototype_demonstration.md)
