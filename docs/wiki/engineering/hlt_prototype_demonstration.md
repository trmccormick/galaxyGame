# HLT Prototype Demonstration

> **Code Alignment Status:** `DESIGN INTENT`
> *Last Updated:* 2026-12-05
> *Page Role:* Owner-confirmed scope and design boundary for the experimental HLT Prototype demonstration. This page does not define the operational HLT Mk1 or the full Luna precursor program.

## Purpose and scope — ESTABLISHED INTENT (2026-12-04)

The HLT Prototype is an experimental technology-demonstration vehicle. It is separate from the operational HLT Mk1 and is not the first vehicle of the operational Mk1 fleet. The immediate work target is the HLT Prototype demonstration mission only, not the complete Luna precursor run.

The prototype's game-concept hardware has already been designed. The task is to finish and reconcile its materials, templates, blueprints, operational data, variants, and fittings, then inspect the existing code against those concrete requirements. Reuse and tune existing assets wherever possible. Identify genuinely missing capabilities and make only the code changes demonstrated to be necessary; do not rebuild systems that already support the required behavior.

## Work order

1. Complete review of the prototype's required materials and relevant template conventions.
2. Complete or correct the prototype vehicle, payload, sample robot, support-equipment blueprints, operational data, and fits.
3. Verify the deployment and landing capabilities required by the demonstration.
4. Once the data and fittings are concrete, inspect the current implementation and trace each required capability through the existing code paths.
5. Record the smallest set of actual data and code gaps needed to support the demonstration.
6. Validate the integrated demonstration through the dedicated HLT Prototype mission-profile test/workstream.

This is a practical dependency order for the prototype work, not a global schedule for Luna development or all GalaxyGame work.

## Reuse and implementation boundary

- Prefer existing blueprints, operational-data patterns, inventory items, lookup services, build/assembly paths, and deployment behavior.
- Existing records and code are evidence to inspect, not proof that every desired behavior is already implemented correctly.
- A mission description or Rake task states the desired outcome and validation target; it does not, by itself, establish the exact hardware specification.
- A recommended fit is a configuration recipe, not free equipment. Components must still be acquired or manufactured, transported, and installed through the game's normal systems.
- Do not invent a new spacecraft/equipment architecture or introduce bespoke simulation behavior without evidence that the existing patterns cannot support the demonstration.
- Keep the simulation at GalaxyGame's intended game scale. Use credible, sourced or defensibly estimated engineering values without turning the prototype into a complete real-world spacecraft design exercise.

## Explicit exclusions

- **Operational HLT Mk1:** a separate vehicle for the subsequent Luna buildup precursor missions.
- **HLT Mk2:** the later Venus-harvesting program.
- **HLT Mk3:** the later Titan-harvesting program.
- **Full Luna precursor run:** not part of the immediate prototype demonstration scope.
- Broader settlement thermal-management design, general satellite architecture, and unrelated mission programs are outside this page unless a specific prototype requirement demonstrates a dependency.

For the operational HLT family and later marks, see [Propulsion Classes & Heavy-Tug Economy](../infrastructure/propulsion_and_heavy_tug_economy.md). For the broader Luna precursor sequence, see [Precursor Mission Deployment](../technical/precursor_mission_deployment.md); that page does not expand the scope of this demonstration.

## Manifest review — current working draft (2026-12-08)

The reviewed working manifest is identified as `hlt_prototype_manifest_v2`, version `2.1`. It describes a deliberately limited demonstration payload:

| Item | Quantity | Demonstration role |
|---|---:|---|
| GCC mining/communications satellite Mk1 | 1 | Early orbital GCC generation and communications |
| CAR-300 deployment robot | 2 | Landing-area preparation and deployment support |
| Surface preparation unit Mk1 | 1 | Regolith sintering / landing-pad preparation |
| Surface communications relay | 1 | Local communications for robots and equipment |
| Robot charging port Mk1 | 1 | Charging interface for deployed robots |
| RTG | 1 | Continuous baseline power |
| Planetary umbilical hub | 1 | Distributes HLT/RTG power to connected surface equipment |
| Solar expansion rig | 1 | Temporary supplemental solar assembly mounted to the HLT external rig port |

The power arrangement in the manifest is intentional: the RTG supplies baseline power through the umbilical hub to the charging port and connected equipment. The temporary solar expansion assembly is mounted to the HLT external rig port by the CAR-300s and is operated directly by the HLT; it is not routed through the umbilical hub. It is not the later permanent solar farm.

The manifest explicitly excludes habitats, full ISRU equipment, a tank farm, permanent solar-grid expansion, PSR mining equipment, atmospheric harvesting, and depot work. Keep this bounded scope separate from the full settlement deployment package.

### Relationship to the generic NPC settlement manifests

The three NPC base-deployment manifest iterations are the reference for the generic, world-agnostic settlement deployment plan that evolved from the original Luna work. Their common robotic core is CAR-300 ×2, SMR-500 ×1, and HRV-400 ×1. That baseline is intended to adapt to other worlds, including Mars, using planetary/site data.

The Prototype manifest currently includes the two CAR-300s but not the SMR-500 or HRV-400. This is not automatically a defect: the Prototype is a limited demonstration, not the full settlement deployment. Confirm whether its selected sample-deployment tasks actually require surveyor or resource-harvester capability before adding either robot. Do not copy the full NPC settlement inventory onto the Prototype simply because it is the generic settlement baseline.

### Draft identity conflicts to reconcile in the working data

The reviewed manifest still describes the payload and craft role as “Phase 0,” and its craft ID is `hlt_prototype_mk1`. That conflicts with established project intent: the HLT Prototype is the Phase 03 demonstration vehicle and is distinct from operational HLT Mk1. Its metadata `pattern_class` also retains a Phase 0 label. Correct these data labels when the manifest/profile package is reconciled; do not treat the stale labels as a change to the mission's identity.

The manifest does not establish a verified payload mass or capacity. Validate the selected cargo against the actual Prototype blueprint and port/fit constraints; do not reuse the stale 800 kg profile value without that validation.

## Validation boundary

The integrated prototype test belongs to the separate HLT Prototype Launch workstream. It should exercise the actual existing creation, inventory, build/assembly, attachment/deployment, and operating paths as far as they are usable, using real persisted game entities and state. It is a diagnostic demonstration of current behavior, not proof that the design or implementation is already correct. The test must expose failures and missing capabilities rather than simulate success.

## Cross-references

- [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md) — canonical equipment-data, inventory, BOM, fit, and build conventions.
- [Material Data and Reference Pricing](material_data_and_pricing.md) — material definitions and costing conventions.
- [Propulsion Classes & Heavy-Tug Economy](../infrastructure/propulsion_and_heavy_tug_economy.md) — HLT family and Mk roles.
- [Precursor Mission Deployment](../technical/precursor_mission_deployment.md) — broader precursor deployment context.
