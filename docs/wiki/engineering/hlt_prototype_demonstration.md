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

The current working manifest is `hlt_prototype_manifest_v2`, version `2.2`. It describes a limited Phase 03 demonstration payload with **9 inventory entries representing 10 physical units**:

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

The current manifest has 9 entries and 10 physical units because the CAR-300 entry has quantity 2. The satellite is deployed before the lunar landing/deployment portion; the mission fit review must therefore distinguish initial launch mass from the mass retained by the HLT after satellite release and from the equipment later deployed on Luna.

### Solar Expansion Rig and solar panels are separate items

The Solar Expansion Rig is mounting framing/support hardware, not a solar panel or a complete panel array. Claude identified four external panel mounts. The intended equipment plan therefore needs **four standard solar panels as a separate manifest entry (quantity 4)**, distinct from the single Solar Expansion Rig. The current v2.2 manifest does not yet list those panels; carry this as an explicit manifest correction for the next revision. Verify the existing panel item identifier and its blueprint before changing the manifest. Do not treat the panels as built into the rig or count the rig as a panel.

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

### Robot data discrepancies — deferred, not part of manifest repair

The CAR-300 and SMR-500 files contain data-quality issues that affect confidence in their mass/dimension entries. Record them so a later focused task can reconcile the robot data; do not redesign or repair the robots as part of the manifest/fit pass.

- **CAR-300:** its blueprint lists 3.5 × 1.8 × 4.2 m and 4,500 kg, while its operational data lists 2.1 × 1.2 × 2.0 m and 1,200 kg. The difference is material to cargo planning. The operational record also has duplicate top-level `interfaces` keys and a zero battery capacity despite other battery-life/power fields. For this pass, flag the physical-data conflict and leave battery/schema repair deferred.
- **SMR-500:** its blueprint is missing physical properties, while its operational data lists 1.5 × 1.2 × 1.0 m and 180 kg. Mobility and some battery/recharge details are also absent. Use the available operational values only as provisional references and mark the blueprint gap; do not fill it in during this pass.

These discrepancies mean the final fit conclusion may be provisional or blocked for the robot entries. That is acceptable: report what is known, show the effect of the conflicting values where useful, and create a later bounded follow-up rather than expanding tonight's work into robot or battery redesign.

The manifest explicitly excludes habitats, full ISRU equipment, a tank farm, permanent solar-grid expansion, PSR mining equipment, atmospheric harvesting, and depot work. Keep this bounded scope separate from the full settlement deployment package.

## Validation boundary

The integrated prototype test belongs to the separate HLT Prototype Launch workstream. It should consume the reviewed manifest and fit assessment, then exercise the actual existing creation, inventory, build/assembly, attachment/deployment, and operating paths as far as they are usable, using real persisted game entities and state. It is a diagnostic demonstration of current behavior, not proof that the design or implementation is already correct. The test must expose failures and missing capabilities rather than simulate success.

## Cross-references

- [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md) — canonical equipment-data, inventory, BOM, fit, and build conventions.
- [Material Data and Reference Pricing](material_data_and_pricing.md) — material definitions and costing conventions.
- [Propulsion Classes & Heavy-Tug Economy](../infrastructure/propulsion_and_heavy_tug_economy.md) — HLT family and Mk roles.
- [Precursor Mission Deployment](../technical/precursor_mission_deployment.md) — broader precursor deployment context.
