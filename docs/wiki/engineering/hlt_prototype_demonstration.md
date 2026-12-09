# HLT Prototype Demonstration

> **Code Alignment Status:** `DESIGN INTENT`
> *Last Updated:* 2026-12-09
> *Page Role:* Owner-confirmed scope and design boundary for the experimental HLT Prototype demonstration. This page does not define the operational HLT Mk1 or the full Luna precursor program.

## Purpose and scope — ESTABLISHED INTENT (2026-12-04)

The HLT Prototype is an experimental technology-demonstration vehicle. It is separate from the operational HLT Mk1 and is not the first vehicle of the operational Mk1 fleet. The immediate work target is the HLT Prototype demonstration mission only, not the complete Luna precursor run.

The prototype's game-concept hardware has already been designed. The task is to finish and reconcile its materials, templates, blueprints, operational data, variants, and fittings, then inspect the existing code against those concrete requirements. Reuse and tune existing assets wherever possible. Identify genuinely missing capabilities and make only the code changes demonstrated to be necessary; do not rebuild systems that already support the required behavior.

## Work order

1. Establish the intended equipment manifest and deployment sequence.
2. Reconcile the manifest's equipment identifiers and counts with current blueprints and operational data.
3. Determine whether the equipment's mass and packed dimensions fit the proposed HLT Prototype craft, including its payload capacity, cargo envelope, and mounting/port constraints.
4. Record conflicting, missing, or incomplete equipment data as deferred follow-up work; do not turn the manifest review into a redesign of the equipment.
5. Once the intended fit is established, inspect the deployment and landing capabilities required by the demonstration.
6. Inspect the current implementation against the concrete manifest and fit requirements, then record the smallest set of actual data and code gaps.
7. Validate the integrated demonstration through the dedicated HLT Prototype mission-profile test/workstream.

This is a practical dependency order for the prototype work, not a global schedule for Luna development or all GalaxyGame work.

## Reuse and implementation boundary

- Prefer existing blueprints, operational-data patterns, inventory items, lookup services, build/assembly paths, and deployment behavior.
- Existing records and code are evidence to inspect, not proof that every desired behavior is already implemented correctly.
- A mission description or Rake task states the desired outcome and validation target; it does not, by itself, establish the exact hardware specification.
- A recommended fit is a configuration recipe, not free equipment. Components must still be acquired or manufactured, transported, and installed through the game's normal systems.
- Do not invent a new spacecraft/equipment architecture or introduce bespoke simulation behavior without evidence that the existing patterns cannot support the demonstration.
- Keep the simulation at GalaxyGame's intended game scale. Use credible, sourced or defensibly estimated engineering values without turning the prototype into a complete real-world spacecraft design exercise.
- For this manifest pass, mass and physical dimensions are the decision focus. Record power, battery, mobility, control, thermal, and other operating-data issues for later work; do not redesign or repair those systems as part of cargo selection.

## Explicit exclusions

- **Operational HLT Mk1:** a separate vehicle for the subsequent Luna buildup precursor missions.
- **HLT Mk2:** the later Venus-harvesting program.
- **HLT Mk3:** the later Titan-harvesting program.
- **Full Luna precursor run:** not part of the immediate prototype demonstration scope.
- Broader settlement thermal-management design, general satellite architecture, and unrelated mission programs are outside this page unless a specific prototype requirement demonstrates a dependency.

For the operational HLT family and later marks, see [Propulsion Classes & Heavy-Tug Economy](../infrastructure/propulsion_and_heavy_tug_economy.md). For the broader Luna precursor sequence, see [Precursor Mission Deployment](../technical/precursor_mission_deployment.md); that page does not expand the scope of this demonstration.

## Manifest review — current working draft (2026-12-09)

The latest Claude working copy located in the session handoff is `hlt_prototype_manifest_v2`, version `2.3`. It describes a limited Phase 03 demonstration payload with **10 inventory entries representing 14 physical units**:

| Item | Quantity | Demonstration role |
|---|---:|---|
| GCC mining/communications satellite Mk1 | 1 | Early orbital GCC generation and communications; deployed before the lunar landing portion |
| CAR-300 deployment robot | 2 | Landing-area preparation and deployment support |
| Surface preparation unit Mk1 | 1 | Regolith sintering / landing-pad preparation |
| Surface communications relay Mk1 | 1 | Local communications support for robots and equipment |
| Robot charging port Mk1 | 1 | Charging interface for deployed robots |
| SMR-500 surveyor Mk1 | 1 | Landing-site survey and subsequent lava-tube exploration/mapping |
| Radioisotope thermoelectric generator | 1 | Continuous baseline power |
| Planetary umbilical hub | 1 | Distributes RTG power to the charging port and connected surface equipment |
| Solar Expansion Rig | 1 | Temporary HLT-mounted solar assembly support; mounting frame, not the solar panels |
| Standard Mk1 solar panel | 4 | Separate panels, one installed on each of the rig's four external mounts |

The v2.3 manifest has 10 entries and 14 physical units: 10 distinct line items with the CAR-300 ×2 and solar panel ×4 quantities. The satellite is deployed before the lunar landing/deployment portion; the mission fit review must therefore distinguish initial launch mass from the mass retained by the HLT after satellite release and from the equipment later deployed on Luna. The v2.3 file is a Claude working artifact; confirm that this is the current local JSON before treating it as the active manifest.

### Solar Expansion Rig and solar panels are separate items

The Solar Expansion Rig is mounting framing/support hardware, not a solar panel or a complete panel array. Claude identified four external panel mounts. The v2.3 working manifest now lists **four standard Mk1 solar panels as a separate entry (quantity 4)**, using the identifier `solar_panel_mk1`. This reflects the intended four-panel assembly, but the panel blueprint, packed mass/dimensions, and actual local-file status still need verification. Do not treat the panels as built into the rig or count the rig as a panel.

The solar assembly is temporary prototype equipment, not the later permanent solar farm. The CAR-300s mount the rig/panel assembly on the HLT external rig port; the HLT operates the solar assembly directly. It is not routed through the Planetary Umbilical Hub.

### Baseline power arrangement

The RTG supplies baseline power through the Planetary Umbilical Hub to the robot charging port and connected surface equipment. The temporary solar assembly is mounted to the HLT external rig port and operated directly by the HLT. This records the intended deployment arrangement only; it does not authorize a battery, power-budget, or electrical-runtime redesign during manifest planning.

### Relationship to the generic NPC settlement manifests

The three NPC base-deployment manifest iterations are the reference for the generic, world-agnostic settlement deployment plan that evolved from the original Luna work. Their common robotic core is CAR-300 ×2, SMR-500 ×1, and HRV-400 ×1. That baseline is intended to adapt to other worlds, including Mars, using planetary/site data.

The Prototype manifest includes the two CAR-300s and one SMR-500. The SMR-500 first surveys the landing area and identifies the preferred landing-pad location; after the CAR-300s prepare the site, it continues into the lava tube to explore and map it for later settlement planning. The HRV-400 resource harvester is not required for this demonstration payload. Do not copy the full NPC settlement inventory onto the Prototype.

### Manifest identity and craft-fit checks

The manifest's `craft.id` currently remains `hlt_prototype_mk1` pending confirmation against the craft blueprint/registry. Do not silently treat that identifier as proof that the HLT Prototype is the operational HLT Mk1. Its metadata `pattern_class` correctly identifies the Phase 03 demonstrator.

The manifest does not establish a verified payload mass or fit. The old 800 kg profile value is stale/unverified and must not be used as an authoritative payload limit. The fit review must inspect the current HLT Prototype blueprint/variant and record:

- each manifest item's verified blueprint mass and packed dimensions, with quantity and subtotal;
- missing values and disagreements between blueprint and operational data, without choosing an arbitrary winner;
- total initial carried mass, mass after the satellite is released, and the retained/deployed equipment mass by mission stage;
- the HLT's verified payload-mass limit, cargo/stowage envelope, and relevant internal/external mounting ports;
- whether each item fits individually and whether the complete load fits by mass and physical envelope;
- which conclusions are confirmed, provisional, or blocked by missing/conflicting source data.

Use packed/stowed dimensions for cargo fit and deployed dimensions only for deployment/site-clearance considerations. Do not assume a total payload-mass check alone proves that the load physically fits.


### Prototype hull blueprint — incomplete working draft (Claude handoff, 2026-12-08)

Claude reports that a working copy of `heavy_lift_transport_prototype_bp.json` was drafted from the earlier HLT/Starship blueprint. The draft keeps the copied blueprint's 163,000 kg empty-mass value, leaves payload capacity and internal ports unchanged, increases external unit ports from 1 to 5, and adds compatible-unit references for the landing legs, landing radar, navigation unit, and power distribution unit. It also adds an `external_equipment_mounts` description, but Claude reports that the current code does not read that list. The rig-port count remains zero because the solar assembly is being represented as a unit rather than a rig.

These are handoff-reported draft details, not independently verified current repository/local JSON facts. The actual working blueprint and all referenced item files must be inspected before a fit conclusion is made.

Open hull/fitting questions from that handoff:

- The solar expansion unit has no blueprint yet, so its identifier is not established in the hull's compatible-unit list.
- Claude found no `landing_radar` blueprint.
- It is unknown whether the 163,000 kg empty-mass figure already includes the reported 16,500 kg landing-leg mass. Avoid double-counting or omitting the legs until the source is checked.
- The modules list was left pending the decision about original item identifiers.
- Claude requested the output of a local `find` command to enumerate the actual engine, tank, navigation, power, landing-control, landing-gear, and cargo-management files. That output was not provided in the handoff, so the Prototype fit audit stopped before the complete equipment fit could be checked.
- The manifest still uses `craft.id: hlt_prototype_mk1`; confirm it against the actual prototype blueprint ID and registry. Do not infer that it is the operational HLT Mk1.

**Landing-leg identifier correction:** A later owner-confirmed review note establishes the intended inventory item identifier as singular `retractable_landing_leg`, quantity 3. Do not copy Claude's plural `retractable_landing_legs` or the v2.3 manifest's `landing_gear_system` wording as an approved item ID. The three legs are craft hardware, not cargo payload. Reconcile the blueprint/fit references to the owner-confirmed singular ID when the relevant local files are reviewed.

The hull's 5 external unit ports are a draft allocation (three landing legs, one landing radar, one solar expansion unit), not a verified fit. Confirm that the actual component IDs, mount types, port semantics, and mass accounting support this allocation. The external-mount list is documentation only unless the runtime is shown to consume it.

### Deferred operational-data and runtime findings from Claude's handoff

These are not part of the manifest mass/dimension repair, but they may block a later integrated Rake test:

- The robot model is a specialized `Units::BaseUnit` and the creation path reportedly requires `mobility_type` in robot operational data. Claude's read-only inspection found that CAR-300 and SMR-500 lack it. Claude did not run tests, so treat the resulting unpack/deployment failure as a code-path risk to verify, not a reproduced test result.
- The robot template v1.1 parses; the older v1.0 template contains a `//` comment and is invalid JSON. Claude proposed a later template revision with physical properties, stowed mass/volume, mobility, and battery fields. No template redesign is authorized in the current manifest-fit task.
- The charging component Claude found is named `charging_ports_module`, not the manifest's `robot_charging_port_mk1`. The reported operational-data file has four power-output ports but a zero charge rate in every mode and contains a `//` comment that makes it invalid JSON. This is a component identity/data issue to reconcile later, not a reason to redesign batteries tonight.
- Claude reports that the craft charging dock methods are on `Craft::Transport::HeavyLander`, while the Prototype currently maps to `BaseCraft`; therefore the intended robot charging path may not be available on the Prototype. This was code inspection only, not a runtime test.

Keep these as bounded follow-up risks. The current work remains manifest composition and craft fit; do not fix robot runtime, mobility, batteries, charging, or craft inheritance as part of this pass.

### Robot data discrepancies — deferred, not part of manifest repair

The CAR-300 and SMR-500 files contain data-quality issues that affect confidence in their mass/dimension entries. Record them so a later focused task can reconcile the robot data; do not redesign or repair the robots as part of the manifest/fit pass.

- **CAR-300:** its blueprint lists 3.5 × 1.8 × 4.2 m and 4,500 kg, while its operational data lists 2.1 × 1.2 × 2.0 m and 1,200 kg. The difference is material to cargo planning. The operational record also has duplicate top-level `interfaces` keys and a zero battery capacity despite other battery-life/power fields. For this pass, flag the physical-data conflict and leave battery/schema repair deferred.
- **SMR-500:** its blueprint is missing physical properties, while its operational data lists 1.5 × 1.2 × 1.0 m and 180 kg. Mobility and some battery/recharge details are also absent. Use the available operational values only as provisional references and mark the blueprint gap; do not fill it in during this pass.

These discrepancies mean the final fit conclusion may be provisional or blocked for the robot entries. That is acceptable: report what is known, show the effect of the conflicting values where useful, and create a later bounded follow-up rather than expanding tonight's work into robot or battery redesign.

The manifest explicitly excludes habitats, full ISRU equipment, a tank farm, permanent solar-grid expansion, PSR mining equipment, atmospheric harvesting, and depot work. Keep this bounded scope separate from the full settlement deployment package.


### Mission plan/profile still carry the older Phase 0 framing

The Claude handoff's `hlt_prototype_mission_plan_v2.json` remains version 2.0 and describes a Phase 0 landing-site-preparation mission. The previously supplied `hlt_prototype_demonstration_profile_v2.json` also retains Phase 0 labels, the `hlt_prototype_mk1` craft reference, and an 800 kg payload-capacity value. The manifest v2.3 instead identifies the work as a Phase 03 HLT Prototype demonstrator. These artifacts have not yet been reconciled.

Record this as a later mission-data consistency task after the equipment manifest and craft fit are established. Do not treat the 800 kg profile value as authoritative, and do not rewrite the plan/profile while the selected craft payload and equipment fit remain unresolved.

## Validation boundary

The integrated prototype test belongs to the separate HLT Prototype Launch workstream. It should consume the reviewed manifest and fit assessment, then exercise the actual existing creation, inventory, build/assembly, attachment/deployment, and operating paths as far as they are usable, using real persisted game entities and state. It is a diagnostic demonstration of current behavior, not proof that the design or implementation is already correct. The test must expose failures and missing capabilities rather than simulate success.

## Cross-references

- [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md) — canonical equipment-data, inventory, BOM, fit, and build conventions.
- [Material Data and Reference Pricing](material_data_and_pricing.md) — material definitions and costing conventions.
- [Propulsion Classes & Heavy-Tug Economy](../infrastructure/propulsion_and_heavy_tug_economy.md) — HLT family and Mk roles.
- [Precursor Mission Deployment](../technical/precursor_mission_deployment.md) — broader precursor deployment context.


## Proposed unit operational-data template v1.5 — pending review

Claude has proposed `unit_operational_data_v1.5.json` as a broader operational-data template update. It is a proposal only; this page does not approve it or claim existing local operational-data files have been migrated.

The template records the intended common unit pattern as **inputs + power → heat + outputs**. The proposed optional fields cover heat dissipation and efficiency; power generation, variable output, and environmental dependency; heat generation by operating mode; physical properties; performance; battery capacity/charge behavior; aliases and operational flags; and a `real_basis` block for documenting sources and methods. It also retains `resource_management` as a legacy block because the current code reportedly still reads `resource_management.generated.mining_gcc.rate`; moving that data to `input_resources` and `output_resources` is deferred until code support exists. The v1.5 changelog says additions are optional and v1.4 records remain valid, but that statement must be checked against actual code behavior.

**JSON-data review responsibility:** compare v1.5 with v1.4 and current operational-data records; identify new/changed fields and their intended meaning; inspect the code that loads, validates, writes, and consumes those fields; and document a field-to-code support matrix and compatibility gaps. Establish whether existing v1.4 records remain supported, need migration, or are intended for deprecation.

**Code responsibility:** if the review identifies missing support, create separate bounded draft code tasks for the required loader, validator, writer, or runtime changes. Do not implement those changes as part of the JSON-only review. Do not adopt v1.5 until required code support and existing-version compatibility are verified. This work is separate from the current HLT Prototype manifest mass/dimension assessment and does not authorize robot, battery, charging, or operational-data repairs during that pass.
