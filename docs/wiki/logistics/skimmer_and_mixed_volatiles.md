# Skimmers & Mixed Volatiles

> **Code Alignment Status:** `PARhIALLY IMPLEMENhED`  
> *Last Audited:* 2026-11-22  
> *Audit Summary:* Reusable atmosphere extraction, proportional raw transfer, CO₂ processing, and craft exhaust code exists. The current skimmer path does not yet connect those pieces into a consistent craft-cargo-to-Luna return calculation. A boiloff implementation was not located in the code search; verify tank and transit processing before concluding it is absent.

**Status**: DIRECTION / OPEN  
**Last Updated**: 2026-11-22  
**Related**: [atmospheric_harvesting.md](../infrastructure/atmospheric_harvesting.md), [atmospheric_escape_and_recovery.md](../infrastructure/atmospheric_escape_and_recovery.md) (natural loss, retention, and optional recovery as resource paths), [terraforming_options.md](../infrastructure/terraforming_options.md), [isru_fabrication_chain.md](../technical/isru_fabrication_chain.md), Luna operations / TEU material

This page records the evolution from the original Mk1 Venus/Titan local-depot harvesting fits to the expanded Venus Mk2 and Titan Mk3 Luna-support missions, plus the shared mixed-volatiles inventory concept. Mk2 and Mk3 are separate chassis; their target roles are development intent, not exclusive destination locks. A compatible Venus-style recommended fit may be used on Mk3 once it exists. This is intended behavior, not a claim that the current implementation is complete.

---

## Early Luna volatile supply — current owner direction (2026-12-04)

The initial Luna precursor and first-human-mission profile imports **N₂ and CH₄ from Earth**. Early Luna must not depend on Venus or Titan harvesting. Local lunar oxygen production develops through the available ISRU pathways; PSR water mining begins with the first human mission and provides the planned water-derived H₂/O₂ pathway.

Vehicle assignments are now explicit:
- **HLT Mk1:** early precursor and Luna logistics, with original Venus and Titan recommended fits retained for local harvesting loops to a Venus depot or Saturn-system depot. These local loops remain valid; the original Mk1 arrangement is impractical for the longer hull trips delivering resources directly to Luna because of cumulative cryogenic propellant boiloff.
- **HLT Mk2:** Venus harvesting arrives sometime after the Luna base is inhabited and PSR ice mining has begun. Luna buildup continues in parallel. Venus delivers CO₂ for lunar Sabatier methane production and some N₂ as a supplement; do not assume Venus supplies the full nitrogen requirement. The launch timing of HLT Mk2 remains OPEN — it is not gated on L1 Depot construction. Full-scale lunar methane production requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂. Depot fuel supply for construction logistics benefits from Luna-based transports using hydrolox while available; this reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2.
- **HLT Mk3:** later Earth-led Titan harvesting, pursued in parallel with Luna's shift to L1 shipyard construction after both depots are operational and lunar methane production is ramping up. Its first supply stage supports Luna before Mars orbital depots and the core cycler loop are operational. After the Mars orbital-depot and cycler network is running, the Saturn/Titan buildout expands into a planetary-system harvesting operation: establish local infrastructure, operate multiple persistent harvesters, and use cyclers to deliver gases to Mars orbital depots. No exact deployment window, fleet count, or throughput is fixed.

Earlier passages on this page that assign early Venus harvesting to Mk1 or make Venus/Titan cargo a Luna bootstrap dependency are superseded by this direction. The current atmospheric-composition, raw-mixture, onboard processing, exhaust, and mass-accounting principles remain relevant to the later Mk2/Mk3 design, subject to vehicle-specific review.

## HLT Mk2 Venus and HLT Mk3 Titan Harvesting — Later Vehicle Programs

HLT Mk2 Venus harvesting begins after the Luna base is inhabited and PSR mining has started, while Luna buildup continues; its launch timing remains OPEN and is not gated on depot construction. Full-scale lunar methane production requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂ for the Sabatier reaction. Depot fuel supply during construction can use hydrolox-assisted logistics — Luna-based transports planned on hydrolox while available, an availability choice that reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2. HLT Mk3 Titan harvesting is a later Earth-led program that benefits from the depots and methane ramp-up. HLT Mk1 supports early precursor and Luna logistics only; it does not perform Venus or Titan harvesting.

### 1. HLT Mk2 — Venus atmospheric harvesting

The Venus mission returns the actual recoverable atmospheric mixture to Luna, after reserving only the portion needed for the craft's own fuel and operational requirements. CO₂ is an important lunar feedstock for methane production, N₂ is a useful supplemental resource, and CO produced during CO₂ processing can also contribute to methane production. Other trace constituents may have additional uses. These are important examples, not an exhaustive list or a fixed cargo specification.

- **Bulk intake:** Capture the actual current Venus atmospheric mixture in proportion to the source atmosphere and the craft's extraction throughput. Do not assume selective capture of only CO₂ and N₂ or hardcode a fixed mixture.
- **Delivered cargo:** Preserve the actual constituent masses of the recoverable atmospheric mixture for Luna. CO₂ is important Sabatier feedstock and N₂ is supplemental, but neither defines the entire payload. CO generated during CO₂ processing can also contribute to methane production, and other trace constituents may have uses. Account for extraction throughput, storage, mission duration, onboard fuel processing, exhaust, leaks, boiloff, and transit losses.
- **Limited onboard processing:** Carry forward the original HLT harvester philosophy: Mk2 processes only what it needs for its own operational fuel and return reserves. It is not a mobile bulk refinery and does not manufacture methane. If captured CO₂ is processed onboard for mission fuel support, account for all products/coproducts and subtract the processed CO₂ from the cargo available to Luna. Retain the other recoverable constituents as cargo for Luna's bulk processing; do not discard them simply because they are not needed onboard.
- **Luna processing:** Delivered CO₂ combines with H₂ derived from PSR water through the Sabatier reaction to produce CH₄ and water. Methane is produced at Luna, not onboard the Venus harvester. Track the water coproduct and recycling.
- **Turnaround:** The craft returns to Luna for offload, inspection, maintenance, repair, refueling, and turnaround as its actual configuration requires. Model mission methane and oxidizer needs separately from delivered atmospheric cargo.

#### Onboard CO₂ processing — current boundary (2026-12-11)

Onboard CO₂ processing is limited to the amount required for the craft's own mission fuel and operational reserves. Do not apply the September 19, 2026 task's fixed 50% cracking fraction or its market-price threshold for CO routing; neither is owner-approved. The CO coproduct may be vented, retained with the mixed-volatile cargo, or stored in optional dedicated capacity, but the choice and timing remain OPEN.

The theoretical mass balance for `CO₂ → CO + ½ O₂` is **16/44 kg O₂ and 28/44 kg CO per kg of CO₂ converted**, before process efficiency or losses. The old task's 32/44 O₂ and 12/44 CO split is incorrect. Producing gaseous O₂ and storing it as LOX are also separate operations: liquefaction, cryogenic storage, and their power/thermal requirements must be accounted for rather than writing gaseous O₂ directly into a LOX tank.

Venting destination depends on where the craft is when processing occurs. Do not assume CO vented during interplanetary transit can be returned to Venus's atmosphere. The exact processing trigger, conversion efficiency, energy use, product phase, tank interfaces, and venting location remain OPEN.

`Mission::TransitEngine` is a stateless transfer planner/arrival-gate helper, not a per-tick transit processor. The old task's proposed `TransitEngine.process_in_flight_chemistry` hook is not adopted. Any later processing must be attached to an explicit mission/craft execution event with persisted timing and mass accounting. The codebase does not yet establish that execution path.

### 2. HLT Mk3 — Titan atmospheric harvesting

HLT Mk3 is the later Titan-specific harvesting program. It has two distinct logistics stages: early deliveries support Luna before Mars orbital depots and the core cycler loop are operational; the mature Saturn/Titan operation uses local harvesting infrastructure and persistent remote harvesters, with cyclers delivering harvested gases to Mars orbital depots. Titan hydrocarbons and N₂ remain important resource interests, alongside other recoverable constituents.

- Capture and track the actual Titan atmospheric mixture and constituent masses. Do not assume methane-only cargo or a fixed hydrocarbon/N₂ ratio.
- **Limited onboard processing:** Mk3 processes only the portion required to obtain its own operational fuel and operating reserves. It is not a mobile bulk refinery. Retain other recoverable volatile constituents as cargo for the configured receiving path, preserving their identities and masses. Early deliveries can return to Luna; in the mature Saturn/Titan operation, cyclers carry cargo to Mars orbital depots.
- Review the long-duration mission's thermal protection, cryogenic storage, insulation, boiloff management, propulsion, endurance, and return logistics against the Mk3 design.
- Determine downstream separation, storage, and processing at the receiving destination from the actual cargo composition and installed equipment. Early Luna deliveries use Luna's receiving and Gas Separator/tank-farm infrastructure; the mature outer-system supply loop requires receiving, separation, storage, and distribution at Mars orbital depots. Do not assume a fixed Titan product list, that every hydrocarbon species is directly usable as methane, or that Titan supplies oxidizer.
- Titan harvesting is not part of the Mk1 prototype, robotic precursor missions, or first-human-mission readiness.

### 3. Shared mixed-volatiles handling principles

- The original Mk1-era harvester concept establishes the cross-generation boundary: onboard processing is limited to mission fuel and operational reserves; bulk processing of the remaining cargo occurs at a receiving depot. This applies to Venus Mk2 and Titan Mk3 even as their equipment fits evolve.
- Venus Mk2 currently supplies Luna. Titan Mk3 initially supports Luna before Mars infrastructure is ready; after Mars orbital depots and the core cycler loop are operational, the mature Saturn/Titan harvesting system uses cyclers to deliver gases to Mars orbital depots. Do not hardcode Luna as the permanent Mk3 destination.
- At the configured receiving depot, unload into mixed-volatile receiving storage and use the shared Gas Separator capability to recover constituents and route them to compatible product tanks. Luna is the early receiver for Venus Mk2 and initial Titan Mk3 deliveries; Mars orbital depots become the receiving points for the mature Saturn/Titan cycler supply loop. If no suitable tank exists or a tank is full, keep the separated constituent accounted for in mixed-volatile storage, subject to capacity, rather than venting/discarding it.
- The incoming constituent mix and available tank capacities can prompt the AI Manager to propose targeted tank-farm expansion. Do not pre-assume a fixed list of gases, tank types, or capacities; derive the need from the actual planetary atmospheric composition, recoverable cargo, existing inventory, and projected demand. Preserve useful trace constituents rather than discarding them merely because they are not primary targets.
- Keep each constituent's mass distinct through extraction, onboard processing, storage, transit, and offload. A generic mixed-gas mass without composition is insufficient for downstream production planning.
- Account for all changes to the source atmosphere, including extraction and craft emissions/exhaust returned to the source.
- Separate mission propellant carried/consumed by the craft from raw atmospheric cargo delivered to Luna.
- Do not treat an atmospheric composition percentage as a guaranteed delivery amount. Actual delivered masses depend on the current atmosphere, throughput, tank capacity, mission time, and losses.
- The exact Mk2/Mk3 hardware fits, payloads, tank capacities, processing rates, transit profiles, and economics remain open until reconciled with blueprints, operational data, code, and mission profiles.



## Existing Code — Partial Building Blocks

The codebase already contains several relevant pieces that should be inspected and consolidated before new services are introduced:

- `TerraSim::AtmosphericTransferService` has a raw mode that transfers gases proportionally and a processed mode that splits CO₂ into CO and O₂.
- `AIManager::AtmosphericExtractionService#execute_extraction` validates the skimmer and source, then calls `TerraSim::AtmosphericTransferService` in raw mode with `source_body` and `target_body`. The default target is Luna. This removes proportional gas mass from the planetary source Atmosphere and adds the delivered mass directly to Luna's planetary Atmosphere. It does not populate the skimmer's atmosphere, `raw_cargo`, or its inventory.
- `AIManager::SkimmerCyclerHandshakeService#execute_atmospheric_extraction` calls that extraction method, then calls `dock_and_transfer_to_cycler` if the skimmer is already docked to a Cycler. That offload method reads gas records from `skimmer.atmosphere`, writes proportional masses into `cycler.definition_data['cargo']`, and removes the same masses from the skimmer Atmosphere. These are different inventories from the source and Luna Atmospheres modified by the preceding extraction call. The two steps are therefore not connected by the inspected code.
- The handshake's separate harvester cargo path, `process_cargo_harvester`, expects `skimmer.raw_cargo` and deducts fuel-refill mass from it. Repository search did not find a `raw_cargo` model attribute/accessor implementation; its existence and persistence need runtime/schema verification. The extraction/offload path writes Cycler `definition_data['cargo']`, not `skimmer.raw_cargo`.
- The specs confirm this separation rather than an end-to-end mission: the extraction spec expects the source body to be Luna and a target body to be another CelestialBody, while docking specs independently seed gas records into the skimmer's own Atmosphere before testing cargo transfer. They do not prove that extraction populates the inventory later offloaded.
- `Resource::AtmosphericHarvester#harvest_gases` is a separate gas-specific helper. It removes a named gas from the source Atmosphere and calls `harvester_unit.store_material`, then `use_resources_for_harvesting`. No production call site for the namespaced `Resource::AtmosphericHarvester` was found. In addition, `Craft::Harvester#harvest_gas` instantiates unqualified `AtmosphericHarvester`, but the inspected class is defined as `Resource::AtmosphericHarvester`; no top-level alias was found. The expected `store_material` and `use_resources_for_harvesting` methods were not found on `Craft::Harvester` in the inspected model. Treat this as an unverified/likely disconnected helper path, not a proven working craft-storage implementation.
- `Craft::Harvester#harvest_atmosphere` exposes `gas_name` and `dust_amount`, and passes `dust_amount` as the gas extraction amount when `gas_name` is present. There is no separate gas amount argument in that method signature. This is another integration/API mismatch to resolve before treating its gas-specific route as operational.
- `Craft::Harvester#apply_exhaust_to_atmosphere!` does add exhaust products to the source body's Atmosphere when the craft is operational. Its propellant consumption remains an estimate derived from extraction rate, not measured tank consumption.
- The skimmer extraction service always selects raw mode. The processed mode in `TerraSim::AtmosphericTransferService` is not selected by this service and is not evidence of the onboard CO₂-to-LOX process described in the operational design.
- A runtime boiloff calculation was not located in this audit. Tank, cryogenic storage, and craft tick/transit paths still need dedicated tracing before treating boiloff as definitively absent.

### Legacy proportional-extraction task disposition (2026-12-11)

The September 19, 2026 proposal to add `CelestialBody#removeRawGas(target_mass_kg)` is superseded by the owner-confirmed raw-intake and mixed-volatiles direction above. Do not implement that method or place the generic transfer on `CelestialBody` solely because the old task proposed it.

The required behavior remains: remove a capacity-limited batch from the source atmosphere in its current proportions, preserve each constituent's mass, and place the batch into the craft's mixed-volatiles cargo path. The generic transfer must remain independent of TerraSim. Its exact home is still OPEN; the candidates recorded above are not a decision. The old task's proposed reuse for regolith/TEU extraction is also not adopted by this atmospheric-skimmer contract; that operation needs its own source/material model.

No implementation task should be created until the generic transfer's home, transaction boundary, capacity/loss semantics, and connection to the craft's actual inventory are resolved. This is later HLT Mk2/Mk3 work, not an HLT Prototype dependency.

### Missions V2 execution boundary — code review (2026-12-09)

The current V2 task executor is not yet an end-to-end harvesting executor:

- `TaskExecutionEngineV2#execute_effect` has no `harvest` / atmospheric-extraction action. Unknown effect actions are logged as skipped and return success, so an unsupported harvest effect could be reported as successful without doing work.
- `transfer_resource_from_effect` and `manufacture_from_effect` currently log the requested operation and return `true`; they do not move inventory or manufacture materials. `check_unit_state_from_effect` also reports success without checking the named unit's actual state.
- The legacy `TaskExecutionEngine` recognizes the legacy task type `harvest`, but `harvest_resources` is itself a placeholder that logs “not yet implemented” and returns success. Its `transfer_resource` effect handler is also a success-only placeholder.
- The V2 engine loads task JSON from `GalaxyGame::Paths::TASKS_V2_PATH` and executes nested `tasks[*].effects`; the generic remote-harvesting guide is documentation, not proof of an executable effect contract.
- `AIManager::AtmosphericExtractionService` currently calls `TerraSim::AtmosphericTransferService` in raw mode from a source body directly to a target body's Atmosphere. It does not create a source-to-craft cargo batch. The subsequent cycler offload reads the skimmer's separate Atmosphere, so the inspected extraction and offload steps are not connected.

**Planning consequence:** Do not create Venus- or Titan-specific executor branches, or treat a Rake/demo log as proof of production execution. The implementation task must first reconcile the V2 effect contract with the existing atmosphere, craft inventory, cycler cargo, and receiving-depot paths. The reusable operation must be configured by source body/site, craft, and receiving destination; preserve constituent mass/composition; enforce real capacity; and report failure when an operation is unsupported or cannot complete. Keep harvesting, bulk separation/storage, and cycler transport as distinct responsibilities. Add source-backed specs that prove mass leaves the source, enters the craft/cargo path, transfers once, and arrives at the configured receiver.

These are existing building blocks, not proof that the end-to-end HLT mission loop is implemented or validated.

---

## Existing Craft Inventory and Storage Paths — Code Audit

The existing data model provides a plausible place to hold a mixed-volatiles batch, but the storage/capacity paths are not yet consistent enough to treat as a working skimmer cargo implementation.

### Craft inventory and composition metadata

- `Craft::BaseCraft` has one polymorphic `Inventory` and exposes its `Item` records through `has_many :items, through: :inventory`. `Craft::Harvester` inherits this.
- `Inventory#add_item(name, amount, owner, metadata)` creates or updates an `Item` record and accepts metadata. The default owner is the inventoryable's owner (or the inventoryable itself).
- `Item.metadata` is already used elsewhere for material composition/provenance. Manufacturing code reads `metadata['composition']`, and specs exercise composition-bearing Items. The intended mixed-volatiles representation is one `mixed_volatiles` Item whose `amount` is total batch mass and whose `metadata['composition']` records each constituent's mass and/or percentage. This is the established Item/metadata pattern; tanks remain capacity constraints, not separate material inventories.
- The craft inventory is distinct from the craft's planetary-style `Atmosphere` association and from a plain `raw_cargo` hash. The current skimmer extraction/offload code does not bridge those representations.

### Attached storage-unit behavior and mismatches

- `Craft::BaseCraft` has attached `Units::BaseUnit` records. Each BaseUnit has its own Inventory, and storage capacity/type/current level are described in its `operational_data['storage']`.
- `Units::BaseUnit#store_resource` is a concrete unit-level storage path: it checks material/storage compatibility and available capacity, writes an Item to the unit's own Inventory, then updates `resources['stored']` and `storage['current_level']`. `remove_resource` has a corresponding unit-level removal path.
- `Inventory#add_item` does not use that unit-level method. For gas/liquid/fuel it finds a compatible attached unit and checks its available capacity, but then calls `store_in_inventory` on the inventory's own Item collection. The separate `store_in_specialized_unit` helper—which would update unit operational storage and create a craft-inventory Item—is not called by `add_item` in the inspected implementation. Consequently the Item record and the selected tank's current-level/resource records can diverge.
- The general-storage check is also inconsistent: `Inventory#available_general_storage` selects units where `unit.storage_type == 'general'`, but `Units::BaseUnit#storage_type` returns `operational_data['subcategory']`, while storage compatibility reads `operational_data['storage']['type']`. A unit configured only with `storage.type = 'general'` may therefore be ignored by the general-capacity check. `Inventory#inventoryable_capacity` separately sums attached units' `storage.capacity`, but that does not repair the preceding `can_store?` gate.
- `Craft::Harvester#can_store?` currently returns true whenever the craft has an Inventory; its comment explicitly leaves actual craft-size/storage-module capacity checking as TODO. Its regolith extraction path therefore does not establish usable physical cargo capacity.
- Unit-level storage and craft-level inventory are separate records. `Units::BaseUnit#collect_materials` copies entries from `resources['stored']` into the craft Inventory and resets the stored hash/current level; the inspected method does not remove the source unit Inventory Items. Do not assume this collection path is a mass-safe move without reconciling both records.

### Existing ISRU producers do not yet share the intended batch representation

The two inspected lunar production paths also disagree about what a mixed-volatiles output is:

- `Manufacturing::MaterialProcessingService#complete_job` handles a declared `mixed_volatiles` output by iterating the Geosphere's stored-volatile composition and adding each non-H2O compound as its own Inventory Item (for example, separate CO2/N2 Items). It does not create one `mixed_volatiles` Item with constituent masses in metadata. H2O is handled by a separate output branch, so it is not part of that mixed output. The service derives fractions from stored_volatiles but does not decrement the Geosphere reservoir in this method; see [Geosphere Materials & Stored Volatile Reservoirs](../technical/geosphere_materials_and_volatile_reservoirs.md).
- `LunaOperationsSimulationService` has a separate TEU estimate: it calculates a scalar mixed-volatiles output and records it under the display name `Mixed Volatiles`. Its `apply_production` helper calls `amount.to_i`, so fractional kg outputs are truncated before being added to Inventory. At the documented 0.05 kg per TEU cycle, a single-cycle output becomes zero. This path does not attach constituent composition metadata.
- The two outputs are not interchangeable: one creates individual chemical Items without a single batch record; the other creates a scalar display-name Item with no composition and integer-truncated quantity. Neither inspected path demonstrates the intended canonical `mixed_volatiles` batch whose metadata holds each constituent's mass.
- The code search did not establish a production gas-separator job path that consumes this canonical batch and produces separated constituent Items. The historical/status note describing a 500 kg `mixed_volatiles` gas-separator input is not, by itself, proof of a live end-to-end code path.

This reinforces the intended direction already recorded above: the skimmer, TEU, and PVE should converge on one mass-primary mixed-volatiles Item representation, with composition metadata consistent with its total amount. The current TEU paths are evidence of implementation divergence, not alternative approved representations.

### Legacy composition-aware separator task disposition (2026-12-11)

The September 19, 2026 proposal to modify `Manufacturing::MaterialProcessingService#complete_job` is not a valid implementation target for the Gas Separator. Its `when 'mixed_volatiles'` branch is currently a **producer-side** world-driven output path: it reads `geosphere.stored_volatiles` and adds individual compound Items. It is not a consumer that takes an existing `mixed_volatiles` cargo Item and separates it. The inspected `Job` model also has no `input_item` association, so the old sample's `input_item.metadata` access is not established by the current service contract.

The intended composition-aware Gas Separator remains a valid capability, but the active code audit has not established a production job path that consumes the canonical mixed-volatiles batch. Do not apply the old patch to the producer branch or fall back to global `crust_volatiles` when processing an atmospheric cargo batch. Define the actual input Item lookup/consumption, composition source, output mapping, efficiency/loss accounting, and destination storage as one coherent consumer contract first. Keep the TEU/regolith producer path distinct from atmospheric-harvesting cargo; both should eventually produce the agreed batch representation from their own source data.


---

### PVE / TEU unit-buffer extraction is not a constituent inventory

The unit-level processing concern contains a second extraction path, separate from `Manufacturing::MaterialProcessingService` and `LunaOperationsSimulationService`:

- `Units::HasProcessing#process_resources` requires `operational_data['processing_capabilities']['thermal_extraction']`, obtains the regolith input rate from the unit lookup data, consumes that amount through the unit's Inventory, then reads `celestial_body.geosphere.crust_composition['volatiles']`. It estimates each volatile from the crust percentage and configured efficiency.
- Gas and liquid products are sent to `store_in_buffer('gas_buffer', volatile, amount)` or `store_in_buffer('water_buffer', volatile, amount)`. The method called `store_in_buffer` accepts the resource name and amount, but only increments the selected buffer's aggregate `current_level`; it does not store the resource name, constituent amount, or a composition map. The buffer therefore cannot later identify which gases make up its aggregate mass.
- `thermal_extract_volatiles` is a separate TEU-specific method. It reads the unit lookup's `processing_capabilities.processes` entry named `volatile_extraction`, consumes regolith, calculates yields from the same `crust_composition['volatiles']`, and writes gases/liquids to `gas_storage` / `liquid_storage` buffers. It has the same limitation: `store_in_buffer` only increments an aggregate level and discards constituent identity.
- Neither method visibly decrements the source Geosphere volatile composition or its material inventory, and neither transfers its outputs into a planetary Atmosphere. The consumed regolith is removed from the unit's own Inventory; the volatile yield is an estimate from composition percentages rather than a demonstrated extraction from a finite, depleted volatile reservoir.
- `process_geosphere!` dispatches to these methods, but repository search found no production caller of `process_geosphere!`, `process_resources`, or `thermal_extract_volatiles`; direct visible calls were definitions/spec coverage. Treat these as callable model methods, not proof of an automatically operating PVE/TEU simulation loop.
- `Units::BaseUnit#process_materials` is another generic route: it checks craft-inventory inputs, routes gas/liquid outputs to buffers and other outputs to `store_resource`, then consumes inputs. Its buffer writes use the same aggregate-only method. The generic `operate` path instead calculates outputs and sends them through `handle_outputs` / `store_resource`; it does not establish a gas-separator-specific separation algorithm.

The unit buffer is consequently a capacity/level counter, not a constituent-resolved material store. It cannot serve as the intermediate mixed-volatiles batch described in the direction above without an existing downstream representation being connected and reconciled.

### Gas-separator processing path not found in active code

- Repository search found gas-separator identifiers in deployment/planning references and test doubles, but did not find an active gas-separator model, service, processing branch, or production call path that consumes mixed volatiles and emits separated gas Items.
- The inspected `Manufacturing::MaterialProcessingService#complete_job` zero-amount output dispatch handles only `H2O`, `mixed_volatiles`, and `depleted_regolith`. It has no corresponding output branches for separator products such as `CO2`, `N2`, `O2`, or `CH4`.
- A historical `CURRENT_STATUS.md` entry describes a gas-separator JSON definition with a 500 kg mixed-volatiles input and world-driven outputs. That is a historical/status statement, not evidence of an active operational-data file or executable processing path. Attempts to fetch the expected operational-data file locations did not resolve; the exact current lookup-data location remains unverified.
- The existing `Units::BaseUnit#process_materials` and `operate` methods are generic resource-handling methods, not evidence of cryogenic fractional distillation. The inspected code contains no separator-specific constituent split, composition-based output calculation, or matching consumption of a mixed-volatiles batch.

**Audit conclusion:** PVE/TEU extraction, constituent-preserving storage, and downstream gas separation are not connected as a validated chain. The existing unit buffer stores only aggregate levels; the manufacturing job path creates separate Items or a scalar label in other paths; and no active separator implementation was located. Keep the existing Craft/Settlement Inventory + Item metadata as the documented candidate batch representation, and reconcile the current unit buffers and job execution paths rather than introducing another inventory abstraction.

---

### Docking cargo transfer is not an established solution

- `AIManager::UniversalDockingService#transfer_payload` calls `transfer_cargo`, but repository search found no production caller of `UniversalDockingService`.
- `transfer_cargo` returns unless both inventories exist and `to.can_process_volatiles?` is true. No definition of `can_process_volatiles?` was found in the inspected repository; the method appears only in this guard.
- If it proceeds, it removes each source Item and then adds an Item of the same name/amount to the destination, but it does not pass the source metadata. A batch's constituent composition and provenance would therefore be lost. It also does not check the destination `add_item` result or wrap the remove/add sequence in a transaction, so failed destination storage could lose the source item.
- The existing `universal_docking_spec` tests docking compatibility only. Its payload-handover section explicitly contains no cargo, equipment, or personnel transfer tests. It does not validate this method.
- The current skimmer handshake's Cycler offload is separate again: it reads skimmer Atmosphere Gas records and writes to Cycler `definition_data['cargo']`, not to the Cycler's Inventory/Items.

**Audit conclusion:** Craft Inventory + Item metadata is the closest existing foundation for the intended mass-primary mixed-volatiles batch. Attached storage units provide capacity/type concepts, and BaseUnit has a unit-level store/remove implementation. But the Inventory, BaseUnit, Harvester, and docking-transfer methods are not yet one coherent, tested cargo lifecycle. Reuse should begin by reconciling these existing paths and their accounting, not by introducing another cargo ledger or inventory abstraction.

---

## Capacity vs Inventory (ESTABLISHED DIRECTION)

| Concern | Owner | Role |
|---------|--------|------|
| Tank / storage unit | `Units::BaseUnit` (craft `has_many`) | Capacity, storage mode, temperature/pressure compatibility, and cooling/maintenance |
| Contents | Craft/base inventory and `Item` records | Actual stored substances, masses, and source/composition metadata |

Tanks answer: “Can this mass and storage mode fit?”  
Inventory answers: “What substance, how much, and where did it come from?”

Do not make a tank's capacity fields the source of truth for cargo composition.

---

## Mixed Volatiles Tracking (DIRECTION)

### Shared downstream intake

- TEU already produces a lumped `mixed_volatiles` inventory item from lunar regolith thermal extraction.
- The gas separator blueprint consumes `mixed_volatiles` and yields individual compounds.
- Venus Mk2 and Titan Mk3 cargo should feed the compatible Luna receiving/inventory/separation path, preserving the actual constituent masses in each captured batch.

### Composition and mass

- **Mass is primary.** Planetary gas records store mass; percentages are derived from the current gas inventory.
- Preserve each captured batch's constituent masses. Do not replace its actual composition with a generic Venus mixture.
- Keep source/batch identity where needed so materially different mixtures are not blindly merged.
- Any `Item.metadata['composition']` representation should remain consistent with the item's total mass; it is a possible implementation shape, not a second source of truth.
- **Initial batch composition (DIRECTION, owner, 2026-11-18):** a captured `mixed_volatiles` item starts from the source atmosphere's current proportions, with some variation. The amount of variation is OPEN. The mass removed from the source atmosphere must equal the mass the batch holds.
- **One item for every producer (DIRECTION, owner, 2026-11-18):** the skimmer, the TEU and the PVE can all produce mixed volatiles. A single `mixed_volatiles` inventory item records each gas's amount in its loaded metadata, so anything that needs to store them uses the same item. A tank is only a capacity check.
- **Onboard fuel processing needs finer tracking (DIRECTION, owner, 2026-11-18; clarified 2026-12-07):** products required for the craft's own mission fuel and operational reserves are tracked as their own inventory, for example O₂ filling a LOX tank or methane retained for propulsion. This is limited mission-support processing, not full onboard refining of the captured atmosphere. Other recoverable constituents remain mixed-volatile cargo for Luna. Exact onboard process details remain OPEN.
- **Composition mirrors the atmosphere gas record (DIRECTION, owner, 2026-11-18):** the `mixed_volatiles` item's metadata lists each gas by chemical formula with its mass in kg, the same way an atmosphere's gas records do. Percentages are derived from those masses and are not a second source of truth. `amount` is the total mass, and merging two batches adds each gas's mass. Whether `molar_mass` is also stored on the item is OPEN.
- **Intake and venting (DIRECTION, owner, 2026-11-18):** the skimmer removes gas in the same proportions as the source atmosphere's current composition until its capacity is full, using a generic raw gas transfer that is not tied to TerraSim (any added variation, above, is OPEN). Anything vented is added back to the source atmosphere with `add_gas`.
- **Code alignment (verified against galaxyGame `89f9941`, 2026-11-18):** `TerraSim::AtmosphericTransferService#perform_raw_transfer` already extracts each gas in proportion to its `percentage`, up to a capacity and a per-body extraction limit, and removes it with `remove_gas`. It delivers 98% to a target body's atmosphere, and the other 2% is not returned to any atmosphere. TerraSim is the terraforming simulation and is not the right home for a generic gas-transfer operation (owner, 2026-11-18); where the generic transfer lives is OPEN. Candidate homes, not a decision: next to `add_gas` and `remove_gas` in `AtmosphereConcern` (a method that removes gas proportionally up to a given mass and returns the per-gas masses), or `Resource::AtmosphericHarvester#harvest_gases`, which removes a single named gas and stores it in the harvester. Writing the extracted masses into the craft's Mixed Volatiles item is not implemented (OPEN).

---

## Open Questions for Implementation Review

- Which existing extraction/transfer service should be the canonical entry point for bulk craft intake, and how should it write constituent masses into craft cargo?
- How should the existing CO₂ processed-transfer logic be reused or separated from planetary atmosphere transfer so it represents onboard HLT processing and CO venting?
- Where is actual propellant consumption recorded, and how should the existing exhaust calculation use it?
- Which tank/craft/transit tick path should apply cryogenic boiloff, and what data already defines tank-specific loss behavior?
- How should cargo, LOX, and methane inventories be represented and transferred between craft, cycler, and Luna base without double-counting?
- Which focused tests prove constituent mass balance from planetary intake through processing, exhaust, transit losses, and Luna delivery?

Implementation belongs in services and specs. This page records the intended behavior so the HLT loop remains simple: capture the current atmosphere mixture, process CO₂, account for exhaust and boiloff, and calculate the mass actually returned to Luna.
