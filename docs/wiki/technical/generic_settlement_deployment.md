# Generic Settlement Deployment

> **Status:** DESIGN INTENT — owner-confirmed direction (2026-12-08)
> **Purpose:** Preserve the reusable settlement-deployment intent carried forward from the original Luna mission and represented by the NPC base-deployment manifest iterations. This page describes the deployment pattern; it does not certify the legacy JSON as world-neutral, blueprint-valid, or runtime-ready.

## Core intent

The NPC base-deployment work began as the original Luna settlement mission and evolved into a **generic, world-agnostic settlement deployment plan**. Its purpose is to describe the capabilities and work needed to establish a settlement, not to prescribe one immutable Luna cargo list.

Luna is the original concrete example. The same deployment intent can apply to Mars or another suitable world with changes driven by planetary and site data. The selected world determines which resources are available, which environmental constraints matter, what equipment is suitable, what can be built locally, and how deployment and construction should be sequenced.

Keep the reusable settlement objective separate from its planetary implementation:

- **Generic deployment intent:** establish the settlement's initial operational capabilities and infrastructure.
- **Planetary/site configuration:** select equipment, materials, quantities, and constraints from the target world and site.
- **Mission composition:** combine reusable tasks and configured phases to deliver and establish those capabilities.

The actual legacy manifests contain Luna-derived items such as regolith-processing equipment and inflatable settlement assets. They are references for the generic plan's evolution, not proof that the same inventory should be delivered unchanged to Mars.

## NPC manifest iterations

The three supplied manifest files are iterations of the same deployment concept, not three separate planetary missions.

All three share this core robotic workforce:

| Robot | Quantity | Capability |
|---|---:|---|
| CAR-300 | 2 | Deployment, assembly, payload handling, and infrastructure work |
| SMR-500 | 1 | Survey, mapping, hazard identification, and resource location |
| HRV-400 | 1 | Resource harvesting and material movement |

The two CAR-300s do not replace the surveyor or resource harvester. These are distinct capabilities that should remain visible when adapting the settlement plan.

### Common settlement cargo

Across the three iterations, the cargo inventory includes the following baseline items:

- Planetary Umbilical Hub ×1; Planetary Power Management Unit ×1; Radioisotope Thermoelectric Generator ×1; communications equipment ×1.
- Solar Expansion Rig ×1 and Compact Solar Panel ×10.
- Inflatable Pressure Tank ×1 and Inflatable Cryogenic Tank ×3.
- 3D Regolith Shell Printer ×1; Planetary Volatiles Extractor Mk1 ×1; Planetary I-Beam Printing Unit ×1; Thermal Extraction Unit ×1.
- Mining Harvester ×1; Surface Preparation Unit ×1 (historical placeholder only); Robot Charging Port ×2.
- Inflatable Habitat Unit ×2.

These are historical common cargo records. The Surface Preparation Unit entry was a placeholder, not a built or deployable asset; do not treat it as a generic settlement requirement or carry it into a current manifest. The current landing-pad sintering direction is an RS-100 modular chassis with an optional microwave-sintering attachment, neither of which is designed or implemented yet. Equipment suitability and quantities must be adapted to the target world's data and current equipment definitions.

### Differences between the iterations

| Manifest | Installed craft changes | Settlement cargo changes |
|---|---|---|
| `npc_base_deploy_manifest_v1.1` | Two multi-purpose cryogenic storage units are listed for CH₄ and H₂; LOX tank record lists 200,000 kg O₂. | Common cargo set; no greenhouse or general-purpose inflatable units. |
| `npc_base_deploy_manifest_v2` | Adds four installed Storage Units; separates multi-purpose cryogenic storage IDs for CH₄ and N₂; LOX tank record lists 190,000 kg O₂. | Adds Inflatable Greenhouse Unit ×2. |
| `npc_base_deploy_manifest_v3` | Retains four installed Storage Units, assigning them to storage ports; LOX tank record lists 160,000 kg O₂. | Retains Greenhouse Unit ×2 and adds General-Purpose Inflatable Unit ×3. |

The methane tank records list 100,000 kg CH₄ in all three iterations. The cryogenic storage records list 50,000 kg per unit. These are values transcribed from the supplied JSON and are not validated performance or mission-load specifications.

All three records identify the craft as `starship_cargo_variant` / “Starship (Landing Cargo Variant)”. Treat that as the historical craft assignment in these source manifests, not as a permanent rule that every NPC settlement deployment must use an HLT or a single launch provider.

## How this informs the HLT Prototype

The HLT Prototype demonstration is deliberately smaller than the full settlement deployment plan. It should demonstrate selected delivery, landing, and surface-deployment capabilities; it should not inherit the entire NPC settlement inventory automatically.

The reviewed Prototype manifest v2.1 includes CAR-300 ×2. The SMR-500 surveyor should be added for the demonstration: it surveys the landing area to identify the best landing-pad location, then continues exploring and mapping the lava tube. The HRV-400 resource harvester is not needed for this limited demonstration. This illustrates why the Prototype should be derived from its own task requirements rather than blindly copying the full settlement robot package.

Keep the craft's installed fit separate from cargo delivered for deployment. A unit installed on the craft, a robot or structure carried as cargo, and a facility assembled at the destination are different manifest concerns.

## Carryover from missions v1 into missions/tasks_v2

Use old missions v1 as a source of operational examples and lessons, not as scripts to copy wholesale or missions to convert one-for-one.

When reviewing an old mission or phase, classify each useful operation as:

1. **Reusable task:** a generic operation suitable for a repeatable v2 task.
2. **Existing task refinement:** a v1 example that can tune a generic v2 task already carried over but not fully tested.
3. **World-specific configuration:** a reusable operation whose inputs, equipment, quantities, conditions, or sequence depend on planetary/site data.

Some intended generic tasks have not yet been carried into `missions/tasks_v2`. Consider those gaps while composing new missions so that generic behavior is not duplicated as mission-specific logic. A Rake demonstration is evidence only for the behavior it actually exercises; it does not prove that EngineV2 supports the same operation through its public workflow.

## Review rules

- Preserve the generic settlement objective while adapting the actual manifest to planetary/site data.
- Compare all three NPC manifest iterations; do not treat the oldest one as the only source or the newest one as automatically final.
- Do not treat the legacy cargo list, installed craft fit, or numeric storage values as validated current specifications.
- Validate every item against current blueprints, operational data, ports, mass/volume, power, and deployment/task support.
- Missing blueprint or runtime support is a gap to record, not a reason to silently omit an intended capability or invent support.
- Do not place the full settlement package on the HLT Prototype merely because the Prototype is being tuned using these references.

## Related pages

- [Missions V2 — Current Plan and Intent](missions_v2_current_plan_and_intent.md)
- [Robot Catalogue](../engineering/robots.md)
- [HLT Prototype Demonstration](../engineering/hlt_prototype_demonstration.md)
- [HLT Mk1 Early Variant Reference](../engineering/hlt_mk1_early_variant_reference.md)
