# Robot Catalogue

> **Purpose:** Inventory the robot designs currently present in the GalaxyGame workspace. This page records what exists in the data catalogue; it does not imply that every robot is fully integrated into mission deployment or has complete runtime behavior.
>
> **Evidence snapshot:** Local workspace file listing and selected blueprint contents reviewed 2026-12-08. The robot JSON files are part of the local data workspace and may be ignored/untracked by Git. Treat the listed file presence as a workspace snapshot, not proof that every file is committed or loaded by production code.

## 1. How to read this catalogue

GalaxyGame robots are mobile units built from blueprints and associated operational data.

Keep these states distinct:

- **Blueprint present:** A robot design record exists in `data/json-data/blueprints/units/robots/`.
- **Operational data present:** A matching operational-data file is present in `data/json-data/operational_data/units/robots/`.
- **Mission referenced:** A manifest, phase, Rake task, or service names the robot.
- **Runtime verified:** The current application can look up, instantiate, deploy, and execute the robot's intended work. This requires code-path and test verification; file presence alone does not establish it.

The workspace inventory reviewed for this page contains 13 robot blueprint files and corresponding operational-data files. Their contents and naming conventions are not yet fully harmonized.

## 2. Available robot designs

### Deployment and surface operations

| Robot | Blueprint ID | Intended role | Blueprint / operational data |
|---|---|---|---|
| **CAR-300 Lunar Deployment Robot Mk I** | `car_300_lunar_deployment_robot_mk1` | Heavy-duty modular surface deployment, assembly, maintenance, payload handling, and precision manipulation for lunar base infrastructure. | Present / present |

The CAR-300 blueprint describes a large, high-payload lunar deployment robot (4,500 kg empty mass; 500 kg stated payload). A prior schema snapshot recorded a 40 kW operating draw in an embedded operational reference; current design places operating characteristics in the separate operational-data record, so verify that value there before treating it as the runtime input. The filename is `car_300_deployment_robot_mk1_bp.json`, but its internal ID is `car_300_lunar_deployment_robot_mk1`. Mission manifests and task files also use the alternate ID/name form `car_300_deployment_robot_mk1` / “CAR-300 Deployment Robot Mk1”. This is a significant identifier reconciliation item; do not silently treat these strings as interchangeable.

### Survey and exploration

| Robot | Blueprint ID | Intended role | Blueprint / operational data |
|---|---|---|---|
| **SMR-500 Surveyor Mk1** | `smr_500_surveyor_mk1` | Advanced surface and subsurface survey; detailed 3D mapping of lunar lava tubes, hazard identification, and resource location. | Present / present |

The SMR-500 is the dedicated survey robot in the current catalogue. It is not a CAR-300 role or an optional feature of the deployment robot. The original NPC base deployment manifest lists one SMR-500 in addition to two CAR-300s.

### Construction

| Robot | Blueprint ID | Intended role | Blueprint / operational data |
|---|---|---|---|
| **ACR-100 Space Construction Robot Mk1** | `acr_100_space_constructor_mk1` | General-purpose autonomous construction, maintenance, and resource gathering in hazardous environments. | Present / present |
| **ACR-200 Space Construction Robot Mk1** | `acr_200_space_constructor_mk1` | Orbital / microgravity assembly of station modules and large structures. | Present / present |
| **ECR-300 Lava Tube Construction Robot Mk1** | `ecr_300_lava_tube_constructor_mk1` | Specialized lunar lava-tube preparation: floor leveling, support construction, and utility installation. | Present / present |

The ACR-100 is the smaller general-purpose construction design. The ACR-200 is designed for microgravity construction and should not be assumed to be a surface substitute. The ECR-300 is specialized for lava-tube interior construction and is particularly relevant to the Marius Hills settlement concept.

### Resource extraction and handling

| Robot | Blueprint ID | Intended role | Blueprint / operational data |
|---|---|---|---|
| **HRV-400 Resource Harvester Mk1** | `hrv_400_resource_harvester_mk1` | Automated planetary-surface resource harvesting and material transport. | Present / present |
| **RPR-200 Miner Mk1** | `rpr_200_miner_mk1` | Dedicated mining / extraction robot. | Present / present |

The HRV-400 is a mobile harvesting and transport platform. The RPR-200 is a separate mining design; do not collapse both into a generic “mining harvester” label without checking their respective operational data and supported tasks.

### Maintenance and repair

| Robot | Blueprint ID | Intended role | Blueprint / operational data |
|---|---|---|---|
| **MRR-100 Maintenance and Repair Robot Mk1** | `mrr_100_maintenance_repair_mk1` | General maintenance and repair support for surface/base equipment. | Present / present |
| **MRR-200 Maintenance and Repair Robot (EVA) Mk1** | `mrr_200_maintenance_repair_eva_mk1` | External maintenance and repair in vacuum / EVA environments. | Present / present |
| **MRR-300 Maintenance and Repair Robot (Titan Variant) Mk1** | `mrr_300_maintenance_repair_titan_mk1` | Maintenance and repair adapted to Titan's atmospheric and cryogenic operating environment. | Present / present |

These are environment- or mission-specialized maintenance variants. The MRR-200 is the relevant external/vacuum design; the MRR-300 is not a general lunar robot.

### Greenhouse and life-support support

| Robot | Blueprint ID | Intended role | Blueprint / operational data |
|---|---|---|---|
| **HAR-100 Greenhouse Monitor Mk1** | `har_100_greenhouse_monitor_mk1` | Greenhouse environmental monitoring and basic plant-health assessment. | Present / present |
| **HAR-200 Greenhouse Assistant Mk1** | `har_200_greenhouse_assistant_mk1` | Plant-health inspection, pest detection, and light greenhouse maintenance. | Present / present |
| **HAR-300 Greenhouse Automation Mk1** | `har_300_greenhouse_automation_mk1` | Higher automation level for planting, watering, nutrient delivery, monitoring, and harvesting. | Present / present |

These robots support greenhouse operations; they are not substitutes for general-purpose surface construction or maintenance robots.

### Logistics and transfer

| Robot | Blueprint ID | Intended role | Blueprint / operational data |
|---|---|---|---|
| **LTR-100 Logistics and Transfer Robot Mk1** | `ltr_100_logistics_transfer_mk1` | Cargo and material transfer, handling, and logistics support. | Present / present |

The LTR-100 provides a logistics role distinct from the HRV-400's resource-harvesting and material-transport function.

## 3. Generic settlement-deployment robot baseline from the NPC manifests

The three NPC base-deployment manifest iterations (`v1.1`, `v2`, and `v3`) are reference versions of a **generic, world-agnostic settlement deployment plan**. The work began with the original Luna mission and evolved into a reusable settlement plan. These are not three separate planetary missions, and the plan is not a Luna-only recipe.

The three iterations retain this common core robotic workforce:

| Robot | Quantity | Capability represented |
|---|---:|---|
| CAR-300 Lunar Deployment Robot Mk I | 2 | Heavy deployment, assembly, payload handling, and infrastructure work |
| SMR-500 Surveyor Mk1 | 1 | Site survey, mapping, hazard identification, and resource location |
| HRV-400 Resource Harvester Mk1 | 1 | Initial resource harvesting and material movement |

The robot set represents distinct capabilities: the two CAR-300s do not replace the SMR-500, and the HRV-400's resource-handling role is separate from construction and survey. The broader manifest iterations vary other settlement infrastructure and cargo. Review those differences as deployment options; do not silently turn one iteration into a fixed universal cargo list or assume every later item is required on the first delivery.

**Planetary adaptation:** Luna is the original concrete example. The same settlement-deployment intent can apply to Mars or another suitable world with changes driven by planetary/site data: environment, terrain, resources, power, construction materials, equipment suitability, and deployment constraints. Preserve the reusable settlement capabilities while adapting the actual cargo, quantities, equipment, and task sequence to the selected world.

This baseline is a source for composing and tuning mission manifests. It does not mean the full settlement package belongs on the HLT Prototype, nor does it prescribe a fixed series of landings.

## 4. Data and naming issues to reconcile

The following are known catalogue issues from the reviewed snapshot. They should be addressed in the robot data before relying on the robots in mission manifests.

| Issue | Finding | Required follow-up |
|---|---|---|
| CAR-300 identifier mismatch | Blueprint filename says `car_300_deployment_robot_mk1`; internal blueprint and produced-item ID say `car_300_lunar_deployment_robot_mk1`; mission references use both forms. | Select one canonical ID and update blueprint, operational data references, manifests, task definitions, lookup aliases, and tests consistently. |
| Robot category values | Some blueprints use `category: robot`, others `category: robots`. | Align with the applicable unit-blueprint template and lookup expectations. |
| Port type values | Some robot records use `port_type: module`; others use `robot_module`. | Confirm the intended robot attachment/port model and normalize only after checking consumers. |
| Physical properties | CAR-300 and ACR-100 expose some physical dimensions/mass; several other robot blueprints do not expose equivalent mass/volume fields in the reviewed snippets. | Add defensible physical properties where required for manifest fitting and transport validation. Do not substitute zero for missing values. |
| Operational-data references | Robot blueprints use more than one reference-path convention. | Confirm the lookup service's expected root and ensure every reference resolves to its matching operational-data file. |
| Operational completeness | File presence does not prove required mobility, battery, storage, task, power, heat, or maintenance fields are valid or consumed. | Validate each blueprint/data pair against templates, lookup services, `Units::Robot`, and actual mission execution. |

### CAR-300 physical-property source — verified code/design boundary (2026-12-11)

Physical mass and dimensions belong to the **blueprint**. Operational data describes operating characteristics and the recommended fit; it should not carry a competing copy of the robot's physical dimensions or empty mass.

The September 26, 2026 review task reported a local-data mismatch (blueprint: 4,500 kg and 3.5 × 1.8 × 4.2 m; operational data: 1,200 kg and 2.1 × 1.2 × 2.0 m). Those files are in the local, potentially gitignored JSON workspace and the reported values have not been rechecked against the current working copy. The current `HasMassCalculation#get_unit_mass` path reads the unit blueprint's `physical_properties` first; it does not read the separate operational-data file's physical-properties block for the robot's mass.

Do not "fix" this by copying one set of physical values into both files. After the current local robot-data work is complete, inspect the CAR-300 pair: verify the blueprint's physical properties and remove any stale duplicate physical-properties block from operational data if it remains. Do not edit the local JSON while another agent is updating it. This is a post-update data check, not a reason to change the blueprint/operational-data boundary.

### Robot fleet v1.3 migration scope

The current default unit-blueprint template is v1.3, but that does not authorize a blanket migration of all 13 legacy robot records. Preserve supported legacy records until an active deployment or verified code consumer requires a specific field or schema change. For the current mission, validate only the robot blueprint/operational-data pairs actually referenced by the active manifest. Treat reference-path cleanup as a data-contract check: `UnitLookupService` scans the operational-data `UNITS_PATH`; it does not itself follow `operational_data_reference.file`. Verify any other pointer consumer before mass-rewriting paths. The legacy `HasMassCalculation` fallback to non-empty `operational_data_reference.physical_properties.mass_kg` must also be considered before deleting such fields.

### Operational properties belong in the operational-data file

The blueprint's `operational_data_reference` is a file reference, not the place to backfill a parallel `operational_properties` object. Runtime power code reads `operational_data`; the separate robot operational-data record is the source for applicable operating characteristics. Required fields are capability-dependent, not a blanket identical set for all 14 robots. The September 26 proposal to populate every robot's embedded `operational_data_reference.operational_properties` is superseded by this boundary.

## 5. Runtime integration is a separate status

A robot blueprint describes a design; it does not guarantee that the game can execute the design's intended role.

A previous code review found a mismatch in the HeavyLander deployment path: `HeavyLander#deploy_units` creates `Units::Robot` records but calls `assign_task(:deploy_from_craft, location: location)` even though the robot API accepts a different argument shape, and no `deploy_from_craft` handler was found. The reviewed robot execution path supported only basic `move` and `scan` task actions at that time.

Treat this as a runtime integration gap to re-check against current code before claiming robot deployment or specialized work is fully operational. The robot catalogue should not hide this distinction.

## 6. Mission-planning guidance

- Preserve robot specialization. Survey, deployment, construction, resource extraction, maintenance, greenhouse operations, and logistics are separate capabilities.
- Choose robots by the work the mission needs, not by treating all robots as interchangeable mobile units.
- Use the three NPC base-deployment manifest iterations as references for the generic settlement-deployment pattern and its common CAR-300 ×2, SMR-500 ×1, and HRV-400 ×1 robotic core. Treat the other cargo differences as options to evaluate, not a locked delivery sequence.
- Adapt the generic deployment plan using planetary/site data rather than treating the Luna example as a universal manifest. Consider ACR-100, ECR-300, MRR-100, RPR-200, and LTR-100 where their capabilities are needed; assign orbital and environment-specific variants only to compatible environments.
- Do not add a robot to a manifest merely because a blueprint exists. Balance mission capability, delivery cost, maintenance, power, charging access, and follow-up needs.
- Before manifest fitting, validate robot mass and volume from the blueprint. Missing physical data is an incomplete validation, not a free or zero-mass robot.

## 7. Source locations

- Blueprints: `data/json-data/blueprints/units/robots/{construction,deployment,exploration,life_support,logistics,maintenance,resource}/`
- Operational data: `data/json-data/operational_data/units/robots/{construction,deployment,exploration,life_support,logistics,maintenance,resource}/`
- Existing legacy architecture note: `docs/architecture/units/robots.md` (historical implementation/lifecycle note; this catalogue is the current wiki inventory)
- Unit and manufacturing blueprint conventions: [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md)
- Mission-specific prototype use: [HLT Prototype demonstration](hlt_prototype_demonstration.md)
- Generic NPC settlement deployment manifest baseline: [Generic Settlement Deployment](../technical/generic_settlement_deployment.md)

---

**Status:** Initial catalogue based on the 2026-12-08 local workspace inventory. The 13 robot designs are present as blueprint/operational-data file pairs in that snapshot. Identifier, schema, physical-property, and runtime integration checks remain open; do not interpret this page as certification that all 13 are production-ready.
