# Luna Settlement Establishment

**Status:** Owner-confirmed mission direction; structured packages require reconciliation  
**Reference site:** Marius Hills Skylight, Luna (14.1°N, 58.2°W), using a suitable lava-tube feature represented by `Structures::LavaTube`.

## Objective

Establish an inhabited, supportable Luna base inside a suitable lava tube. Robotic precursor missions progressively deliver the equipment, power, communications, resource handling, habitat infrastructure, and support systems needed for the first crew. Early water can come from several distinct pathways. TEU processing may make some hydrogen (H₂) available, while PVE provides oxygen (O₂) from regolith processing; some of those local streams can be combined to synthesize limited water (H₂O). Imported H₂ can also be combined with local O₂ to make water. An optional methane (CH₄) power-generation system can consume methane and O₂, producing energy, CO₂, and H₂O. These outputs depend on equipment, feedstock, process yields, and power-system configuration. None of these pathways is PSR ice mining: dedicated PSR ice-mining operations begin with the First Human Mission. Robotic development of the lava tube continues after crew arrival.

The objective is not to complete and pressurize the entire lava tube before people arrive. The initial crew occupies the prepared habitat modules while robots continue sealing and developing the larger protected volume.

## Mission sequence

### Precursor Landing 1 — initial surface and industrial capability

Deliver and commission the initial uncrewed surface infrastructure, including the power/comms foundation, regolith handling, early ISRU equipment (TEU/PVE), gas separation, and appropriate storage/buffering. TEU may provide some H₂ and PVE provides O₂; combining a portion of those streams can produce limited water. Imported H₂ can supplement this pathway. Optional methane-fueled power generation can also produce water and CO₂ while generating energy, consuming O₂ in the process. These are synthesis/combustion outputs, not extraction of water ice; quantities depend on feedstocks and equipment. Establish the operating area and robotic capability needed for later work.

The current profile/manifest package has known reference and content mismatches. The guide states the intended role; it does not certify the current manifest as complete or internally consistent.

### Precursor Landing 2 — lava-tube and habitat preparation

Continue uncrewed development with lava-tube survey/access work, habitat and sealing infrastructure, life-support support, and robotic construction capability. Prepare the initial occupied area and the systems needed for crew arrival.

Do not interpret this landing as requiring the entire lava tube to be sealed, pressurized, or completed before the crew arrives.

### First Human Mission — crew arrival and PSR mining start

Deliver the first crew and the mining equipment plus supporting power, handling, processing, storage, and safety systems required to begin PSR ice mining. **PSR mining begins with this mission, not during the robotic precursor period.**

Water synthesized from TEU-derived or imported H₂ with PVE-derived O₂, and water produced by optional methane/O₂ power generation, may support limited initial use. Methane power generation also produces CO₂ and consumes O₂. Dedicated PSR ice mining provides the planned scalable water feedstock; that water can then be electrolyzed to provide hydrogen and oxygen. The crew's arrival does not stop robotic construction, lava-tube sealing, manufacturing, or logistics work.

## Resource and supply assumptions

- Early nitrogen (N₂) and methane (CH₄) are imported from Earth.
- Do not make Venus or Titan deliveries prerequisites for the first human mission or initial habitation.
- Early TEU/PVE operations provide distinct streams: some H₂ may be available from TEU processing, while PVE provides O₂. Combining these streams can synthesize limited H₂O. Imported H₂ can also be combined with local O₂ to produce water.
- Optional methane-fueled power generation can react imported CH₄ with O₂ to produce energy, CO₂, and H₂O. It consumes O₂, so its operation must be balanced against life-support and industrial oxygen demand. The amount of water depends on fuel availability and system configuration.
- These early water-production pathways are separate from dedicated PSR ice mining. PSR mining is the planned scalable water source for sustained H₂/O₂ production; it begins with the First Human Mission.
- Do not assume early synthesized water eliminates the need for PSR mining, or describe the synthesis pathway as ice extraction.
- Methane synthesis is not a new or future technology gate. Small-scale Sabatier production can be an available early option when CO₂ and H₂ are available (CO₂ + 4H₂ → CH₄ + 2H₂O); full-scale production can expand later when sustained feedstocks and infrastructure are available.
- Methane imports remain an option for craft and settlement demand. The AI Manager can choose between importing methane, producing it locally at an available scale, storing it, or consuming it in optional methane/O₂ power generation, based on inventory, feedstocks, power, oxygen balance, and cost. These are operational choices among available technologies, not mandatory sequential mission milestones.
- Methane production outputs must be captured/assigned to inventory or another valid destination rather than silently discarded. Water and CO₂ from methane/O₂ power generation should likewise be represented as usable outputs where the modeled system supports them.
- Hydrolox production and methane synthesis are separate capabilities with different inputs and uses.

## Concurrency

The three mission packages have a logical readiness relationship, but the overall Luna buildout is not a single serial checklist. Robotic construction, equipment commissioning, procurement, manufacturing, and logistics can overlap whenever their own dependencies and resources permit. After crew arrival, robotic work and human operations continue in parallel.

## Site and hardware variability

The guide identifies the reference settlement site and operational objective. Actual lava-tube dimensions, access, terrain, resource conditions, equipment quantities, and construction requirements must be resolved from site data, world data, reviewed blueprints, and mission constraints. Do not hardcode site-specific quantities into a reusable mission profile when the runtime can resolve them from the selected target.

## Confirmed phase-level conflicts in the reviewed snapshot

The two landing plans contain phase assignments that cross the intended mission boundary:

- The Landing 1 plan includes `habitat_module_deployment` using `inflatable_habitat_placement_v2`. Habitat placement belongs to Landing 2's lava-tube/habitat preparation scope, not the initial Landing 1 power/ISRU foundation. Remove it from Landing 1's active plan unless a specific early external habitat module is deliberately confirmed as part of the first landing.
- The Landing 2 plan includes `water_extraction_setup` using `psr_ice_mining_v2`. This conflicts with the agreed rule that PSR crater ice mining begins with the First Human Mission. Landing 2 may survey and prepare access, identify the PSR site, and prepare equipment interfaces, but it must not execute the mining operation.
- The Landing 2 plan's `airlock_sealing` phase notes that the lava-tube entrance is pressurized and sealed. Do not make completion of the entire tube seal/pressurization a prerequisite for crew arrival. The initial occupied habitat area must be independently safe; robots continue sealing and developing the larger protected volume after crew arrival.
- The Landing 1 plan's `tank_farm_infrastructure` phase uses the broad `gas_processing_v2` phase reference. Verify that its tasks actually establish storage/buffering and separation appropriate to the first landing; do not assume the phase name proves its effects.

These are mission-boundary errors, not reasons to create new mission profiles. Reassign or split reusable phases/tasks only after checking their actual task effects and the full task catalog.

## Known package reconciliation

- The older `luna_base_profile_v2` and `precursor_mission_profile_v1` share a combined legacy plan/manifest path. Treat them as a compatibility or validation path pending an explicit decision; they are not two additional independent missions.
- The combined precursor plan places PSR mining before crew arrival and includes an early L1/LEO supply phase. This conflicts with current intent and must not be preserved as the authoritative sequence.
- Precursor Landing 1 has a manifest filename mismatch and a habitat-module scope mismatch requiring review.
- Verify all shared phase/task references against the intended work before reusing them.

## Success intent

The settlement reaches a state where the first crew can safely occupy the initial habitat, operate the base, begin PSR mining with the required support systems, and continue robotic lava-tube development. Exact quantities, dates, and throughput are not defined by this guide.
