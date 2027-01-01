# Inventory Items and Active-Unit Lifecycle

> **Status:** Owner-confirmed lifecycle intent; current implementation paths are inconsistent and not yet unified.
> **Last reviewed:** 2026-12-31
> **Scope:** Finished equipment represented as inventory items and converted into active unit records, including robots and installable battery packs.

## 1. Established game intent

A robot is a **unit**, not a special kind of inventory record or a permanently running object stored inside inventory.

The lifecycle is:

1. A completed robot (or other installable unit) exists as an inventory item. Inventory represents equipment available to be transported, stored, traded, or installed.
2. When the item is deployed/installed, the required quantity is removed from that inventory.
3. The system creates a new active unit record in the application model (currently represented by `Units::BaseUnit` and specialized unit classes such as `Units::Robot` / `Units::Battery`).
4. The active unit is associated with its operating context: attached to a craft, settlement, or structure, or located/deployed where the applicable workflow requires it.
5. Runtime behavior acts on the active unit record, not on the consumed inventory item.

The inventory item and active unit are two lifecycle states of the same equipment design. The conversion is not merely a status flip on the inventory row: the item quantity is consumed and a separate active-unit record is created. A unit can later be detached or decommissioned and returned to inventory through an explicit reverse lifecycle operation; this must preserve identity/condition where the design requires it rather than silently duplicating equipment.

A **recommended fit** is a recipe or configuration requirement. It is not equipment and does not create a free unit. A fit operation must establish that the required inventory item exists, consume the required quantity, create the active unit from the unit's operational-data definition, and attach it to the intended host. Missing inventory or missing operational data must be reported as a failure, not silently skipped or replaced with an empty record.

## 2. Unit, module, rig, and host boundaries

- A robot is a specialized **unit**. It follows the same inventory-to-active-unit lifecycle as other units; its robot-specific behavior and capabilities come from the active unit's type and operational data.
- A battery pack is also a separate installable **unit**. It is not the robot's embedded battery data and is not a module or rig merely because it connects to another unit. The same generic pack concept can be installed on robots or craft where supported.
- Modules and rigs remain distinct installable component categories with their own records and attachment rules. Do not infer category from a substring in an item identifier (for example, a module ID need not contain the word `module`).
- The host/parent association represents installation or attachment. The installed unit remains its own record with its own identity and operational data.
- Blueprint physical properties (mass, dimensions, construction identity) and operational-data properties (behavior, power, mobility, capacity, charge state/configuration) remain separate as defined in [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md).

## 3. Existing code paths — evidence, not a unified contract

The repository currently contains several different approaches. They must not be treated as interchangeable until the active mission path is selected and reconciled.

| Path | Observed behavior | Important limitation |
|---|---|---|
| `UnitModuleAssemblyService.process_units` | Finds a unit item in the settlement inventory, creates a new `Units::BaseUnit` attached to the target, then decrements or destroys the item quantity. Its RSpec verifies active-unit creation and inventory removal. | The created unit receives only `{'port' => ...}` as operational data. It does not load the full unit operational-data record. The service also rescues broad errors and may return the target after logging. |
| `FittingService.fit!` | Checks inventory, looks up unit operational data, creates an active unit (selecting `Units::Battery` for IDs matching `battery`), and attaches it through `install_unit`. | The inspected implementation checks that an item exists but does not decrement or remove the inventory item. This can duplicate equipment across inventory and active configuration. |
| `HasUnits#add_unit` | Looks up operational data and directly creates/attaches a `Units::BaseUnit`. | It does not consume an inventory item; it is a direct creation helper, not the inventory conversion path. |
| `HasUnits#install_unit` | Attaches an already-created `Units::BaseUnit` to a host. | It does not create the unit or consume inventory. |
| `EscalationService.create_automated_harvester` | Directly creates a `Units::Robot` from looked-up HRV-400 operational data and attaches it to a settlement. | This bypasses inventory consumption. Frozen `/docs` records Earth as supplier of last resort and the mission JSON as a seed pattern; they do not establish an owner-approved direct-create exception. The old task overview still lists the water-escalation work as pending precursor-architecture review. Treat the code comment “Earth-delivered for MVP” as implementation rationale, not design authority. |
| `Manufacturing::UnitDeployment.deploy_from_inventory` | Attempts to consume an inventory item, look up operational data, and create a deployed `Units::BaseUnit` at a location. | It removes inventory before confirming lookup success; a failed lookup can lose the item. The inspected code has no matching focused service spec and no repository call site was found in the reviewed search. Treat it as an unverified/possibly legacy path until usage is established. |
| `missions_v2:demonstrator` Rake | Directly creates active units from manifest `installed_units`, attaches them to the HLT, and separately creates stowed cargo items in craft inventory. | This is a separate demonstrator harness, not the HLT bootstrap. Its honest-exit behavior now reports exceptions and exits nonzero, but its engine invocation remains incompatible; the installed-unit loop bypasses inventory consumption and cargo metadata uses `hardware_type` rather than the deployment effect's `unit_type`. |

The `UnitModuleAssemblyService` RSpec is the clearest existing test of the item-to-active-unit transition. It should be treated as a behavioral example, not proof that the whole service is ready: a separate draft records recurring setup failures caused by inventory/storage fixture assumptions and broad exception handling. See the [unit-assembly inventory fixture diagnosis task](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/backlog/drafts/validation-support/2026-12-06-MEDIUM-TEST-FIX-UNIT-MODULE-ASSEMBLY-INVENTORY-SETUP.md).

## 4. Active-unit runtime and specialization gap

The database association used by hosts is `HasUnits` / `base_units`, whose records are `Units::BaseUnit`. `BaseUnit` disables Rails single-table inheritance via `self.inheritance_column = :_type_disabled`. The inspected inventory assembly path and `HasUnits#add_unit` both create `Units::BaseUnit` records, not `Units::Robot` instances. The robot-specific model contains task queue, mobility, movement, scanning, and battery methods, but those methods are not automatically invoked merely because a BaseUnit has `unit_type: 'car_300...'` or another robot identifier.

This is a critical unresolved runtime boundary: establish how an active unit of robot type receives and executes robot behavior. Do not assume that the presence of `Units::Robot` or passing its isolated model specs proves that inventory-created robot records use that behavior.

Likewise, a battery pack must remain an independently identifiable active unit attached to its host. Robot/craft power behavior must read and update the installed pack(s), rather than silently creating an embedded default battery on the host. The detailed battery data contract and charging behavior remain an open implementation design; this page establishes only the equipment lifecycle and separation.


### 4.1 Current battery implementation evidence (2026-12-11)

- `Units::Robot` includes `BatteryManagement` and `RechargeBehavior`. The concern stores `capacity`, `current_charge`, and `drain_rate` inside the host's own `operational_data['battery']`; its initialization callback supplies a default 100/100 battery for new records. Robot movement and scanning call `consume_battery` on the robot itself with fixed costs (5 and 3). The mobility-based drain method returns fixed values for wheels/legs and a fallback for other values.
- `Units::Battery` also includes `BatteryManagement`, with default charge/discharge limits of 50/75 kW. Its self-discharge method accepts elapsed hours and is explicitly marked untested.
- `RechargeBehavior` calls the host's battery methods and uses a placeholder fixed recharge amount. It does not establish a real charger-to-pack energy transfer.
- `Craft::Satellite::BaseSatellite#process_tick` contains a special lookup for the first attached `satellite_battery` unit and directly reads/writes its battery hash. This is satellite-specific and does not provide a common robot/craft host interface or multi-pack aggregation.
- `Game#advance_by_days` advances settlement units via `consume_resources`, docked/free craft via `process_tick`, and shared settlement services. Manufacturing separately converts elapsed days to hours (`days * 24`). The reviewed settlement robot service selects/logs robot units but does not itself prove robot task execution. Do not infer that isolated `Units::Robot` methods are invoked by the simulation loop.

These are source-inspection facts, not a validated energy model. In particular, numeric battery amounts are not consistently typed as kWh versus kW, and elapsed simulation time is not yet consistently converted into battery energy consumption. The Phase 03 review should establish only the conversions required by its actual tick interval; a global clock redesign is not implied.

## 5. Demonstrator implications and current blockers to verify

The HLT Prototype mission needs the normal lifecycle to work for robots and other payload units. Before claiming the demonstrator is ready, validate these concrete issues against the exact active Rake/profile and current working data:

1. **Inventory conversion path:** choose and use one supported path that consumes the inventory item and creates an active unit with the correct operational data.
2. **Operational-data initialization:** `UnitModuleAssemblyService` currently creates skeletal unit data; `FittingService` loads operational data but does not consume inventory. Neither currently satisfies the complete contract alone.
3. **Robot behavior dispatch:** active robot records are stored through the BaseUnit association, while robot behavior is implemented on `Units::Robot`. Prove the actual active record can execute the robot tasks required by the demonstration.
4. **Battery host contract:** separate battery-unit installation, discovery, charge/discharge, charging interface, and missing-pack behavior are not unified across robot and craft. The satellite tick contains a specialized `satellite_battery` lookup and is not a generic solution.
5. **Inventory test fixture and coverage:** the UnitModuleAssemblyService spec has a separate draft diagnosis for storage capacity/seed failures. Confirm seed calls actually persist items before interpreting assembly assertions. The FittingService spec verifies that components are fitted but does not assert that inventory quantities decrease; the inspected TaskExecutionEngineV2 spec contains no deployment/inventory examples. These tests therefore do not yet enforce the complete lifecycle contract.
6. **Mission Rake path:** the existing `missions_v2:demonstrator` is a separate test harness. It directly creates installed units rather than consuming those units from inventory; its current engine invocation is incompatible and now fails honestly. Do not treat it as the HLT bootstrap or as acceptance evidence for the canonical lifecycle.
7. **TaskExecutionEngineV2 deployment effect:** `deploy_unit_from_effect` consumes a settlement inventory item and creates active `Units::BaseUnit` records inside a transaction, but it returns `true` if no settlement is loaded, sources operational data from blueprint `physical_properties` rather than `Lookup::UnitLookupService`, and can create a minimal unit if blueprint lookup fails. It searches inventory metadata for `unit_type`; the demonstrator cargo seeding writes `hardware_type`, so the two paths do not agree on the item metadata contract.
8. **Demonstrator engine invocation:** `missions_v2:demonstrator` constructs `TaskExecutionEngineV2.new(mission_id)` and calls `execute_next_task`, but the engine expects a target body plus optional manifest/path and defines `run_next_task`, not `execute_next_task`. The honest-exit fix now reports exceptions to stderr, exits nonzero, and rejects zero-task runs. The harness therefore fails honestly rather than printing a false completion report.
9. **Robot task execution:** the inspected `TaskExecutionEngineV2` effect dispatcher supports deployment/state/connection/resource actions but has no robot-specific task-execution action. Unsupported effect actions return `false` (not success). The isolated `Units::Robot#execute_current_task` method has no call site and is not evidence that the V2 mission engine invokes it.
10. **Deployment service safety:** `Manufacturing::UnitDeployment.deploy_from_inventory` can remove inventory before a successful operational-data lookup and needs a regression test if retained as an active path.

These are code-inspection findings, not runtime verification. The exact HLT Rake and mission data may expose additional blockers. A successful test must show observable state: inventory quantity decreases, the expected active unit exists with the correct type/data and attachment/location, its intended behavior executes, and required resources/charge change as expected.

## 6. Service responsibilities — intended separation

Keep services narrow and avoid multiplying overlapping deployment mechanisms:

- **Inventory** owns available item quantities and storage constraints.
- **Lookup** resolves the canonical unit operational-data definition by ID.
- **Assembly/deployment orchestration** validates availability, consumes inventory, creates the active unit, and associates it with the target context as one coherent operation. Failure should not lose inventory or leave duplicate active equipment.
- **Host associations** represent installation/attachment; they should not secretly create or destroy equipment unless the owning lifecycle operation explicitly calls for it.
- **Active-unit behavior** performs the unit's work and updates its own state.
- **Mission/Rake orchestration** sequences the scenario and reports observable outcomes; it should use the normal inventory and deployment path rather than manually recreating it.

Whether one existing service should be repaired and standardized, or two distinct services retained for different deployment contexts, remains to be decided after tracing actual callers and mission examples. Do not create another service before that audit.

## 7. Source locations

- `app/models/inventory.rb`, `app/models/item.rb`
- `app/models/units/base_unit.rb`, `app/models/units/robot.rb`, `app/models/units/battery.rb`
- `app/models/concerns/has_units.rb`, `app/models/concerns/battery_management.rb`, `app/models/concerns/recharge_behavior.rb`
- `app/services/unit_module_assembly_service.rb`
- `app/services/fitting_service.rb`
- `app/services/manufacturing/unit_deployment.rb`
- `app/services/logistics/inventory_manager.rb`
- `spec/services/unit_module_assembly_service_spec.rb`
- `spec/models/concerns/has_units_spec.rb`
- `lib/tasks/missions_v2_demonstrator.rake`, `lib/tasks/lunar_base_pipeline.rake`

Related wiki: [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md), [Robot Catalogue](robots.md), [HLT Prototype Demonstration](hlt_prototype_demonstration.md).

## Current implementation recheck — 2026-12-31

This dated section updates the 2026-12-11 source audit. Earlier observations remain historical where they differ from the current code below.

### AI Manager and TaskExecutionEngineV2 integration

- Inside the intended `AIManager::Manager` instance path, `advance_time` uses `StrategySelector`, whose `execute_via_task_engine` can call `TaskExecutionEngineV2.execute_resource_task` for resource acquisition/imports. However, no production Manager instance construction/caller was found, so this internal chain is dormant, not active production behavior. It is **not** mission-plan execution or active-unit deployment.
- `TaskExecutionEngineV2#run_next_task` exists as a one-task outcome API, but no call site was found. `settle` still uses `execute_tasks`, which iterates the task plan and reports per-task results without a truthful aggregate outcome or stop-on-first-failure behavior. The separate aggregate-results task remains current and undispatched.
- The effect dispatcher returns `false` for an unsupported effect; it does not treat unknown actions as successful skips.
- `deploy_unit_from_effect` still returns `true` when no settlement is loaded, which can make a missing deployment context look successful. It searches settlement inventory metadata by `unit_type`, while the current demonstrator cargo seed writes `hardware_type`. It uses blueprint physical properties rather than `UnitLookupService` operational data and can create a minimal `BaseUnit` when blueprint lookup fails. There is no focused deployment/inventory spec for this effect.

### HLT bootstrap and demonstrator Rakes

- `hlt_prototype_bootstrap.rake` remains a scaffold with `BUILD` placeholders for later phases; it is not an implemented HLT flight/deployment sequence.
- `missions_v2:demonstrator` is a separate test harness, not the HLT bootstrap. The honest-exit fix is now integrated: exceptions are reported to stderr and exit nonzero, and a zero-task run is rejected. This corrects the earlier observation that the Rake continued to a success banner after task failure.
- The demonstrator still cannot execute against the current engine contract: it constructs `TaskExecutionEngineV2` with the mission ID as its target-body argument and calls `execute_next_task`, which is not defined (the current method is `run_next_task`). It therefore fails honestly rather than completing a valid mission task sequence. Its installed-unit loop still creates active units directly from manifest entries; its separate cargo loop writes inventory metadata under `hardware_type`.

### Active-unit runtime and creation paths

- `Units::BaseUnit` disables STI through `inheritance_column = :_type_disabled`. The main deployment paths create `Units::BaseUnit`; setting `unit_type = 'robot'` does not make those records instantiate as `Units::Robot`.
- `Units::Robot#execute_current_task` remains isolated; no call site was found. `Game#process_units` calls `unit.operate(time_skipped)`, but the Manager/simulation path does not currently run a robot task queue.
- `UnitModuleAssemblyService` consumes an inventory item and creates/attaches a `BaseUnit`, but the created operational data is only a minimal port record rather than the unit's full operational-data record. Its existing spec covers basic creation/consumption, not the full lifecycle contract.
- `FittingService.fit!` checks that inventory exists and creates/attaches an active unit, but does not decrement/remove the inventory item.
- `Manufacturing::UnitDeployment.deploy_from_inventory` removes inventory before confirming operational-data lookup succeeds; a failed lookup can lose the item. No current repository caller or focused service spec was found in the reviewed search.
- `EscalationService.create_automated_harvester` directly creates a `Units::Robot` from HRV-400 operational data and attaches it to a settlement, bypassing inventory. The historical `/docs` evidence is not a clear owner-approved exception: `RESUPPLY_AND_ESCALATION_ARCHITECTURE.md` establishes Earth as supplier of last resort and describes the initial mission as a seed pattern; `TASK_OVERVIEW.md` records the water-escalation task as pending precursor-mission architecture review; `CURRENT_STATUS.md` reports automated harvester deployment as implemented. The current code comment “Earth-delivered for MVP” is implementation rationale, not sufficient authority to bypass the now-confirmed inventory-item lifecycle. Keep this exception open for owner reconciliation.

### Current conclusion

The canonical inventory-to-active-unit path is still not established end to end. The code contains several partial or competing paths, but no single verified path consistently consumes the inventory item, loads full operational data, creates the correct active-unit type, attaches it to the intended host/location, and hands it to ongoing AI Manager/robot behavior. The Manager currently uses the task engine for resource acquisition, not robot deployment/task execution. Keep this review open; do not change code, operational JSON, mission manifests, or the HLT sequence as part of this documentation update.