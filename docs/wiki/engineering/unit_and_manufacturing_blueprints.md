# Unit & Manufacturing Blueprints

> **Code Alignment Status:** `VERIFIED AGAINST CODE`  
> *Last Audited:* 2026-12-09  
> *Audit Summary:* Confirmed active: `blueprints.rb` (Blueprint ORM backbone with `can_manufacture?`, `consume_runs`, `calculate_efficiencies`), `base_unit.rb` (Units::BaseUnit with full method signatures matching wiki descriptions — `job_types`, `process_materials`, `operate`, `processing_type`), `fabricator.rb` (Mk1-Mk3 stub pattern), and `base_craft.rb` (vessel registry with `HasUnits` association) all match signatures described in this page.

## Status: VERIFIED ACTIVE (code-grounded)

This page is the canonical wiki entry for unit composition, facility manufacturing schemas, and operational data roles. All content is grounded in live code inspection (`galaxy_game/app/`). Legacy docs are cited as harvest sources but carry no authority.

**Harvested from legacy sources:**
- `docs/architecture/units/base_unit.md` (frozen doc) — Unit persistence contract & lifecycle
- `docs/architecture/units/3d_printed_fabricators.md` (frozen doc) — Mk1-Mk3 fabricator registry
- `docs/architecture/units/initial_3d_printer.md` (frozen doc) — Luna ISRU starter printer intent
- `docs/architecture/units/robots.md` (frozen doc) — Robot two-state (Item <-> Unit) lifecycle
- `docs/architecture/units/manifest_integration.md` (frozen doc) — Mission manifest unit seeding
- `docs/architecture/units/propulsion.md` (frozen doc) — Propulsion unit registry & naming standards
- `docs/architecture/manufacturing/MANUFACTURING_SYSTEM_OVERVIEW.md` (frozen doc) — Manufacturing chain intent
- `docs/gameplay/mechanics.md` — Player-first task priority overview

---

## 1. Scope & Separation

| Boundary | What it owns | Owner in this wiki |
|----------|-------------|--------------------|
| **StarSim (astronomy/)** | Celestial body generation, orbital mechanics, star-system initialization | [System blueprints](../astronomy/system_blueprints.md) - documents StarSim: procedural system generation and loading JSON systems to initialize that part of the game |
| **Unit & Manufacturing Blueprints** | Constructed units (craft, satellites, harvesters), structural modules, stations built from components, jobs, build queues, and production-pipeline schemas | **This page** |

**Rule:** Anything that produces matter, energy flow, or build state - *not* celestial/planetary initialization - lives under this engineering scope. If it describes an item that appears in the crafting catalog (materials, intermediate parts, finished units), it is a blueprint data role and belongs here.

### 1.1 From game intent to a defensible equipment-data design

Use the following evidence layers when turning a mission or game requirement into equipment data:

- **Rake tasks and mission descriptions** express the intended game outcome and the behavior a test should validate. They are requirements to investigate, not automatically settled hardware specifications, JSON field requirements, or implementation contracts. A Rake test can show what the current code does; its description alone does not prove that the desired capability exists.
- **Current code** establishes what is implemented and what behavior the application actually consumes. It may be incomplete or inconsistent with owner intent; report that gap rather than treating current behavior as the desired design.
- **JSON templates** establish the data structure, field conventions, and expected shape. They do not supply the engineering design or justify invented values.
- **Existing JSON records and examples** show current practice, not guaranteed correctness. Check them against templates, consuming code, related records, and tests; preserve and report inconsistencies.
- **The active wiki** records established design intent, architecture, and open options. When it conflicts with code, distinguish a stale implementation note from a possible design change and record the discrepancy for owner review.
- **Blueprints** describe the proposed or selected equipment/platform design, its composition, and build requirements. **Operational data** describes the operating characteristics and configuration that the application consumes. Neither should be filled in merely to make a task appear complete.

### Physical connection-port definitions — OWNER-CONFIRMED DIRECTION (2026-03-30)

Connection-port counts and types are part of the host platform's physical design and belong in its **blueprint**, not in operational data. Operational data describes runtime state and the generic/recommended starting configuration; NPCs may use that recommended fit, while players may customize installed equipment subject to the blueprint's actual physical interfaces and capacities.

A port is a finite physical connection. **Zero means zero capacity**, not unlimited capacity. Missing port definitions must not be replaced by generic default counts or an assumed docking port; an incomplete/missing blueprint definition should be surfaced for correction rather than silently granting installation or connection capacity. The blueprint lookup must use the actual host craft's blueprint identity/category, not a hardcoded unrelated craft blueprint.

Settlements also need physical connection capacity for installed surface units. A surface hub/umbilical may provide the shared physical connection and routing point where direct host-blueprint ports are not the appropriate representation. That hub/routing architecture is distinct from the craft's own blueprint-defined ports; topology, compatibility, routing, and live transfer behavior require separate verification.

**Current source snapshot — 2026-12-19:** `HasBlueprintPorts#get_ports_data` still checks `operational_data['ports']` before looking up blueprint data, contrary to the owner-confirmed source-of-truth direction. It now uses `default_blueprint_id`/`blueprint_category` rather than the former hardcoded `generic_satellite` lookup, and logs/returns `nil` if no blueprint ports are found rather than granting generic counts. Separately, `Craft::BaseCraft#blueprint_ports` still assumes a `default_port` when `operational_data['blueprint_ports']` is absent or empty, and `has_available_docking_port?` uses that result. These are distinct remaining implementation mismatches; this documentation records them but does not authorize code changes.

Recommended workflow: interpret the mission/task intent; locate the relevant Rake task and test path; inspect the actual code path; inspect the applicable templates and existing JSON examples; map existing, incomplete, missing, and conflicting capabilities; research or calculate engineering values with traceable sources; then propose the blueprint and operational-data changes. Label findings as verified, owner-reported, proposed, or unresolved. Do not invent numbers, silently convert a proposal into an established design, or edit runtime code/data during a planning-only review.

### 1.2 Simplified simulation, realistic starting values, and game-scale design

GalaxyGame is a game simulation, not a complete real-world engineering-design package. Use real technology, common materials, published performance data, and defensible engineering estimates to establish credible starting values. Do not attempt to reproduce every subsystem, control loop, component, or physical interaction of a real spacecraft, factory, computer, or settlement.

The default equipment model is deliberately consistent:

- **Inputs:** materials, consumables, and other required resources.
- **Power / energy:** operating demand or other energy input.
- **Outputs:** useful products, by-products, and waste materials.
- **Heat:** useful or waste thermal energy produced or required.
- **Operating properties:** only the additional characteristics needed for gameplay, such as throughput, efficiency, capacity, mass, maintenance, service life, operating limits, and compatibility.

Use the same general model for units, modules, rigs, craft equipment, industrial facilities, and settlement systems wherever it fits. A new machine should normally be another data-defined configuration of this model, not a reason to invent a bespoke simulation architecture.

Realistic values are starting points, not a demand for exact real-world replicas. Research values from credible sources, record provenance and assumptions, and adapt them to a consistent game scale. Use estimates or ranges when exact values are uncertain. Do not invent precision, and do not ask the owner to supply specialist engineering specifications. Agents should research, calculate, and recommend defensible values, explaining material gameplay consequences and leaving genuine design choices for owner review.

Model only the physical behavior that creates useful gameplay decisions or consequences. Prefer aggregate rates, capacities, efficiencies, thresholds, and state changes over detailed continuous physics. Add complexity only when a demonstrated gameplay requirement cannot be represented adequately by the common model. Realism is the foundation for believable behavior; it is not a mandate to simulate every real-world detail.

The industrial expansion loop is a central gameplay purpose: extract resources, process and manufacture useful products, transport and deliver them, build more infrastructure and equipment, then expand extraction and production. Natural deposits need not have an arbitrary purchase price simply because they contain valuable material; model the costs of access, extraction, processing, equipment, power, maintenance, and delivery. Infrastructure, production scale, experience, and newer technology generations should be able to change costs and performance over time when supported by a credible basis.

For equipment generations such as Mk1 and Mk2, use the same underlying data model while changing relevant values and capabilities. Improvements may include efficiency, throughput, mass, reliability, maintenance, or manufacturing cost. Do not assume every metric improves automatically; research and justify the differences.


### 1.4 JSON templates, versions, and compatibility — ESTABLISHED INTENT (2026-12-08)

JSON templates and their versioning rules belong in this canonical equipment-data wiki page. This applies to **both blueprint JSON and operational-data JSON**; versioning is not limited to operational data. Blueprint templates define the structure and conventions for equipment identity, composition, materials, manufacturing, physical properties, and platform/fitting definitions. Operational-data templates define the structure and conventions for equipment operating characteristics and configuration. Each record's version identifies the structure/version against which that record was authored. Versioning helps identify records that may be stale as either data model evolves. It is not a rule that every record must be converted immediately or that older records become unusable whenever a template changes.

The data model must allow different generations and types of equipment to coexist. A new blueprint may introduce equipment-specific design, manufacturing, material, physical, or interface fields; its operational data may require additional fields for new operating behavior. Those fields may be essential to the new equipment while irrelevant to older or unrelated equipment. Adding them must not make existing blueprint or operational-data records invalid merely because they do not contain them.

Compatibility and evolution principles:

- **Field applicability is conditional.** A field may be required for a particular unit type, capability, or behavior without being required for every unit record.
- **Safe automated updates are preferred.** When a template adds fields or changes structure, code may normalize or update older records automatically when the applicable defaults or transformations are unambiguous.
- **Fallbacks preserve existing behavior.** If a legacy record lacks a field, code should use a defined default, fallback, or existing behavior where that is safe and meaningful.
- **Inference must be defensible.** Code may derive a missing value from existing data when the relationship is reliable. It must not silently guess a value when doing so could produce incorrect behavior.
- **Unit-specific requirements remain real requirements.** A new unit that depends on new metadata must provide it or have it safely derived; this does not impose that metadata on unrelated older units.
- **Legacy versions remain usable.** New code should continue to read and operate on supported older records through explicit compatibility handling. A record being older than the current template does not by itself mean it is broken.
- **Version status and migration status are distinct.** The version identifies the record's structure; migration/normalization records whether an update has been applied. Do not confuse a newer codebase with proof that every data record has been migrated.
- **Flag unsafe cases.** If a required value cannot be defaulted or inferred safely, report the record for review or migration rather than silently fabricating data.

When either a blueprint-template or operational-data-template version changes, review the actual differences and determine which fields apply to which equipment types, manufacturing definitions, and operating behaviors. Assess code support across loading, validation, normalization/migration, writing, blueprint/manufacturing use, and runtime consumption. Record compatibility for existing versions and any gaps. Template definitions alone do not prove that code supports their fields. Conversely, adding a field to a template does not automatically require all existing records to adopt it.

### Operational-data reference boundary — ESTABLISHED INTENT (2026-12-11)

A blueprint's `operational_data_reference.file` points to the separate operational-data record. It is not a second home for that record's operating properties. Fields such as `operational_properties.power_consumption_kw`, mobility behavior, battery characteristics, supported tasks, and recommended fit belong in the operational-data JSON, with applicability determined by the equipment's actual role and capabilities. Physical dimensions and mass remain blueprint properties.

The current code supports this separation in part: `Lookup::UnitLookupService` loads unit records from the operational-data `UNITS_PATH` tree, and `EnergyManagement` reads power rates from the unit's `operational_data` (preferring `resource_management.consumables.energy_kwh.rate`, then `operational_properties.power_consumption_kw`). Do not populate `operational_data_reference.operational_properties` in blueprints as a substitute for missing or incomplete operational-data files. Do not impose one blanket field set on every robot; define required properties by capability and verify the actual consumers.


The current project is early enough that the immediate migration burden is small, but the compatibility model should be established now so later hardware generations can introduce new metadata without breaking older equipment. Specific template proposals (including operational-data v1.5) remain proposals until reviewed against current records and code; do not treat a proposed template as an approved global conversion.


### JSON data path root — source-verified convention (2026-12-19)

`GalaxyGame::Paths::JSON_DATA` is already the JSON data root: it resolves to `GALAXY_JSON_DATA_PATH` when that environment variable is set, otherwise to `Rails.root/app/data`. Named descendants such as `TEMPLATE_PATH`, `UNITS_PATH`, `CRAFTS_PATH`, and `STRUCTURES_PATH` are built from that root.

When constructing a path from `JSON_DATA`, join the relative child directories directly (for example, `JSON_DATA.join('blueprints', 'crafts', ...)`). Do **not** append another `'json-data'` segment; that duplicates a directory already represented by the configured root. Prefer the most specific existing `GalaxyGame::Paths` constant, and inspect the initializer/current environment before changing a path. A previous OrbitalShipyardService fix corrected exactly this duplicated-segment error.

### Current robot-template migration boundary — verified source snapshot (2026-12-11)

`transform_component.rb` uses `unit_blueprint_v1.3.json` as the default template for new unit blueprints. That does not by itself require every existing robot blueprint to be converted immediately. Follow the compatibility rules above: migrate a record when an active deployment, required field, or verified code consumer needs it, not merely because a newer default template exists.

The `operational_data_reference.file` field remains the documented pointer from blueprint to its separate operational-data record. In the inspected code, `Lookup::UnitLookupService` loads operational-data JSON by scanning the configured `UNITS_PATH` tree; it does not itself follow the blueprint's `operational_data_reference.file` pointer. No generic runtime reader of that pointer was established in this review. Before bulk-changing path prefixes, identify the actual consumers and verify the active lookup path. `HasMassCalculation` still contains a legacy fallback to `operational_data_reference.physical_properties.mass_kg`; do not remove a non-empty legacy value without confirming that the blueprint's top-level physical properties replace it.


### 1.2.2 Working design concepts — structures, operational fit, and shipyard support

These concepts are still being built out and have not yet been validated across the Luna, LEO, and L1 deployments. They describe the current design direction, not a finalized schema or proof that all required runtime relationships already work.

The working model distinguishes:

- **Blueprint:** describes the physical structure or facility, its identity, physical properties, construction materials and requirements, capacity, and supported interfaces or compatible contents.
- **Operational data:** holds the recommended operational fit. This applies to structures/facilities as well as units, modules, and rigs. For facilities, the physical shell remains generic and the operational profile defines its intended role and recommended equipment fit; see [Settlement Infrastructure](../infrastructure/settlement_infrastructure.md) for the established facility model.
- **Installed configuration:** describes what is actually present at a particular instance. A recommended fit is not proof that equipment or components have been manufactured, delivered, or installed.

A reusable physical structure may support different work through its operational configuration, where its capacity, interfaces, environment, and resource requirements permit. Whether the current templates and runtime support all such configurations—including structures contained within structures or included in an operational fit—must be validated before proposing schema or code changes.

The shipyard concept is deliberately narrower than manufacturing. A shipyard is a structure with storage, robots, and supporting assembly hardware. It assembles spacecraft from supplied parts and components and repairs existing craft using the same basic hardware; it does not manufacture those parts. Local industrial facilities produce what local resources and capabilities allow, while components that cannot be produced locally are imported. In the initial Sol pattern, Luna supplies bulk materials and large components, and Earth supplies fine electronics and specialized precision components.

A depot has a separate role: it stores and supplies spacecraft fuel. A station may accommodate a shipyard, a depot, other facilities, or some combination, but the physical arrangement and scale should emerge from concrete deployments rather than a premature taxonomy.

The same general infrastructure may be usable on planetary surfaces, inside lava tubes, and in orbital settlements where compatible. Real-world station concepts are planning references for form and environment, not a mandate to reproduce every engineering detail.

### 1.2.1 Operating environment, location, and resource work

Hardware performs work at the location where it is operating, subject to its capabilities, operating environment, and available infrastructure or connections. The environment changes the context of an operation; it should not create separate, name-specific resource systems.

- **Ground units** operate on the planetary strategic surface map. They can survey, prepare terrain and sites, develop infrastructure, handle material over short distances, and contribute work to a location. Surface work advances abstract site state (for example, unprepared to prepared) and updates the location's inventory or stockpile quantities. The simulation does not track each bucket, load, individual particle, or physical pile movement.
- **Spacecraft** primarily operate in space and move cargo/resources between orbital locations, stations, and planetary destinations. When docked at a station or landed on a landing pad, a spacecraft can interact with the infrastructure and inventory at that location, subject to the same capability and connection rules as other hardware operating there.
- **Harvesting and processing are distinct operations.** Harvesting removes or collects material from a source and makes it available as inventory. Processing equipment consumes available inputs and produces outputs. An atmospheric harvester may have a source world and a separate delivery location; the configured route and operating capability determine where its collected material is delivered.
- **Craft and unit names are not runtime capability contracts.** The engine should use configured capabilities, inputs, outputs, power, heat, throughput, location, and available connections. Labels such as rover, harvester, or HLT may describe game-world designs, but should not by themselves select bespoke runtime behavior.

This is the shared gameplay model for ground units and spacecraft. It does not claim that every listed operation is currently implemented or connected to EngineV2; runtime support must be verified separately.


### 1.2.3 Portable manufacturing capability and independent design progression — OWNER-CONFIRMED DIRECTION

Manufacturing capability is not tied to a planet, settlement, or manufacturing origin. A design can be built at any location that has the required facilities, materials, manufacturing processes, technical knowledge/training, and supporting infrastructure. A colony does not need to manufacture everything on Earth or import finished equipment solely because it is away from Earth. Local production is limited by what that location can actually support; items or processes beyond its capability must be obtained elsewhere until the necessary capability is developed.

Keep three concepts separate:

- **Blueprint generation / design revision (for example, Mk1, Mk2, Mk3):** describes the engineering design itself—its geometry, performance, interfaces, materials/specifications, and capabilities. A newer generation represents an improved or changed design when the corresponding blueprint exists and is available.
- **Industrial technology level and manufacturing capability:** describes the processes, facilities, tooling, automation, skills/training, tolerances, and quality that a location can support. It affects which designs and processes can be manufactured and how well the selected process can realize them; it does not silently change the underlying blueprint revision.
- **Material selection and quality:** describes the actual materials and grades available and permitted by the blueprint/process. Material source may affect composition, finish, and physical properties where the design allows alternatives; geographic origin alone is not a manufacturing method or quality rating.

The same Mk1 blueprint can therefore be manufactured at different locations and at different levels of process capability. A more capable facility may produce that same Mk1 design with better process control or finish, but it has not thereby turned the design into Mk2. Conversely, a newer blueprint does not become locally manufacturable merely because the location wants it; the required facilities, materials, technology, and training must be available.

For visual production, do not assign an “Earth style,” “Luna style,” or “Mars style” based only on manufacturing location. The object's appearance should reflect the actual blueprint, manufacturing process/capability, and selected materials. Exact technology-level tiers, process unlocks, quality modifiers, allowed material substitutions, and their quantitative effects remain OPEN; do not adopt historical chat examples as fixed levels or values.

### 1.2.4 Data generation and technology progression — OWNER INTENT (2026-12-30)

Hand-crafting every piece of game data is too time-consuming as the game grows. Early technology and foundational equipment should be created by hand to establish the initial designs and technology base. Later data may be generated when useful, including technology that has no direct real-world equivalent.

Generation is a development and data-preparation capability, not a requirement for playing or testing the game. The game must remain operable on systems that do not have an LLM or the resources to run one. Existing, validated game data must remain usable without invoking a generator. Generated records can be prepared in advance and then consumed as ordinary game data.

Generated technology must build on existing handcrafted assets. Technology advancement and improvements should develop from designs, equipment, materials, and capabilities already established in the game, rather than introducing unrelated inventions without a connection to that foundation.

The intended capability is broader than blueprint and operational-data generation. It may support other structured game data where there is a useful template, an authoritative source of context, and a way to check the result. The specific data domains and relationships should be established from actual requirements; generation should not be assumed to be appropriate for every kind of data.

`GameDataGenerator` was an experimental test with mixed results, not a completed or dependable general-purpose generator. Its current implementation is tied directly to a local Ollama client and template-driven JSON output. Current callers and related experiments cover several different ideas, but their presence in source does not establish that those workflows are complete, supported, or suitable for runtime use. The implementation and its limitations are documented in [Optional game-data generation](../technical/optional_game_data_generation.md).

There is no requirement to generate additional game data now. Further development is optional and should be undertaken only when a concrete need justifies it.

### 1.3 Inventory items, capacity, and aggregate assemblies

For the lifecycle of finished equipment items—especially conversion of a robot or battery pack from an inventory item into a separately persisted active unit—see [Inventory Items and Active-Unit Lifecycle](inventory_items_and_active_unit_lifecycle.md). That page records the owner-confirmed item-to-active-unit intent and distinguishes it from the several current code paths that create, fit, attach, or deploy units.



Prefer the existing inventory and lookup services over special-purpose storage or component systems. Materials, gases, fuels, parts, and finished products are inventory items. A tank or other container is equipment that defines capacity and any relevant compatibility/operating limits; the contents are still ordinary inventory items. Capacity checks determine whether an item/quantity can be stored. Do not build a separate inventory simulation for each tank type or stored substance.

Use individual item records where the game's economy, ownership, manufacturing, purchase, transport, or installation requires an actual item. Use aggregate quantities where repeated elements only matter collectively. For example, a solar-shade swarm may record `CNT Panel Mk1: 1,000`; panel metadata plus quantity determines aggregate shading. A worldhouse may use estimated panel and I-beam counts for construction, then track aggregate damaged and replacement quantities. The model need not identify which particular panel or beam failed. Calculate collective performance, material requirements, repair inventory, and estimated repair time from type metadata, counts, condition, labor, and available supplies.

The aggregate entity (such as the swarm or worldhouse) owns the relevant counts and state. Do not create thousands of individual live units or bespoke per-element simulations unless a specific gameplay feature requires individual identity. Keep the estimate credible and internally consistent, but do not mistake it for a detailed structural or physical engineering model.

Variant operational data may provide a recommended NPC or player starting fit. This is a configuration recommendation, not free equipment and not a fixed loadout. Each component remains an inventory item that must be purchased or manufactured, transported to the assembly location, and installed through the existing build/assembly path. Reuse existing blueprint, variant, operational-data, and lookup-service conventions rather than introducing a parallel craft configuration architecture.

---

## 2. Unit Hierarchy & Model Contract

### 2.1 `Units::BaseUnit` - Abstract Base for All Physical Entities

`Units::BaseUnit` is the concrete base class for every physical entity in a Settlement or Craft. It provides standardized persistence, location tracking, and resource storage.

**Database:** `base_units` table (table_name set explicitly; inheritance column disabled).

| Attribute | Type | Requirement | Description |
|-----------|------|-------------|-------------|
| `identifier` | String | **Required** | Unique WTC registry ID (e.g., `IHU001`, `ROBOT-XXXX`) |
| `name` | String | **Required** | Human-readable label |
| `unit_type` | String | **Required** | Categorical slug (e.g., `"housing_unit"`, `"robot"`, `"fabricator"`) |
| `owner` | Polymorphic (`Player \| Settlement \| Organization`) | **Required** | Parent owner |
| `attachable` | Polymorphic (`Settlement \| Craft`) | Optional | Parent container (plug-into a craft port) |
| `operational_data` | JSONB | **Critical** | Complex nested state - the "JSONB black box" |
| `location` | `CelestialLocation` | via `has_one` | Current celestial body |
| `inventory` | `Inventory` | via `has_one`, dependent: :destroy | Items held by this unit |

**Included concerns:**
- `HasModules` - internal module slots
- `HasRigs` - rig attachment slots
- `EnergyManagement` - power draw tracking (delegated via `energy_usage -> power_usage`)
- `Units::HasProcessing` - resource processing
- `AtmosphericProcessing` - atmospheric extraction/processing
- `HasExtraction` - extraction operations
- `RigAttachable` - rig-to-unit binding

**Key lifecycle hooks:**
| Hook | Effect |
|------|--------|
| `before_validation :load_unit_info` | Loads unit catalog data into `@unit_info` from JSON lookups |
| `after_create :initialize_unit` | Performs post-creation setup |
| `after_create :create_inventory` | Every BaseUnit gets an Inventory record on creation |

**Key methods (verified in code):**

| Method | Return / Effect | Code location |
|--------|----------------|---------------|
| `job_types` | Array of supported job type slugs from `operational_data['job_types.supported']` | base_unit.rb |
| `max_concurrent_jobs` | Integer from `operational_data['job_types.max_concurrent']`, defaults to 1 | base_unit.rb |
| `supports_job_type?(type)` | Boolean - checks if type is in job_types | base_unit.rb |
| `processing_type` | String from `operational_data['processing_type']` | base_unit.rb |
| `storage_manager` | `Storage::StorageManager` instance (lazy-initialized) | base_unit.rb |
| `population_capacity` | Integer from `operational_data['capacity']`, defaults to 0 | base_unit.rb |
| `input_resources / output_resources` | Arrays of resource hashes from `@unit_info` | base_unit.rb |
| `collect_materials` | Collects stored materials from all attached BaseUnits into inventory; clears storage. Returns count of items collected. | base_unit.rb |
| `process_materials(craft_inventory)` | Checks input availability, converts inputs to outputs (gas -> gas_buffer, liquid -> liquid_buffer, others -> resource). Consumes inputs. Returns boolean. | base_unit.rb |
| `operate(time_skipped)` | Core simulation tick: calculates inputs/outputs, handles outputs via `handle_outputs` | base_unit.rb |
| `process_resources(resource_name)` | Processes a specific material - consumes input rate, smelts via material composition, stores outputs by type. Returns true/false. | base_unit.rb |
| `current_location` | Resolves attachable location or direct location | base_unit.rb |
| `target_thickness_mm` | Integer from `operational_data['target_thickness_mm']` or `@unit_info` | base_unit.rb |

**Subclass registry:**
- `Units::Fabricator` - 3D printing of parts/materials (see section 2.4)
- `Units::Robot` - mobile autonomous actor (see section 2.5)
- Plus all concrete subclasses: Habitat, Extractor, etc.

**Unit-model refactor status — source-verified (2026-12-19):** The May 6 refactor task remains marked ACTIVE, and the May 11 implementation task's completion claims should not be read as proof that every unit class is fully operational-data-only. `BaseUnit#job_types`, `max_concurrent_jobs`, `processing_type`, and `population_capacity` do read operational data, but other paths still use the separately loaded `@unit_info` catalog payload (including `input_resources`/`output_resources` and fallback values). `Units::Habitat` itself contains a comment documenting unresolved overlap with `PopulationManagement`: Habitat reads `operational_data['habitat_systems']`, while the concern expects direct `population_capacity`/`current_population` attributes. Habitat also retains legacy `consume_resources`/`produce_resources` methods that call global `Resource` helpers and print to stdout. The old `LunarRegolithProcessor` and `MoxieUnit` model files are absent in the inspected tree; do not assume those specialized Ruby subclasses exist or are instantiated by deployment. The current runtime trace remains the authority for which class and data path actually executes.

### 2.2 `Blueprint` - Blueprint ORM Backbone

**Database:** `blueprints` table (belongs_to :player).

**Blueprint ownership boundary — source-verified (2026-12-19):** `Blueprint` currently belongs to `Player` through `player_id`; no polymorphic `owner_type`/`owner_id` association exists. `Player` currently declares `has_many :blueprints` twice (one explicit `foreign_key: :player_id`, one default association), so the inverse association fix is present but duplicated. A March 14 task proposed future ownership by players, corporations, and settlements through a polymorphic owner, but explicitly marked that as separate backlog work. Do not describe corporate/settlement blueprint ownership as implemented or introduce it without a new approved migration/design.

| Attribute | Type | Requirement | Description |
|-----------|------|-------------|-------------|
| `name` | String | **Required** | Blueprint identifier / name |
| `current_research_level` | Integer | >= 0 | Research progression level |
| `material_efficiency` | Float | >= 0 | Material efficiency modifier |
| `time_efficiency` | Float | >= 0 | Time efficiency modifier |
| `licensed_runs_remaining` | Integer or nil | >= 0, allow_nil: true | Manufacturing license runs (nil = unlimited for NPCs) |

**Verified methods:**

| Method | Return / Effect | Code location |
|--------|----------------|---------------|
| `materials` | Hash of material names -> amounts via `BlueprintLookupService` | blueprint.rb |
| `can_manufacture?(qty)` | Boolean - checks licensed_runs_remaining (unlimited for NPCs) | blueprint.rb |
| `consume_runs(qty)` | Reduces licensed_runs_remaining by qty; no-op for unlimited NPCs | blueprint.rb |
| `calculate_efficiencies` | Computes derived material/time efficiency from research effects in JSON catalog data | blueprint.rb |

### 2.3 `Craft::BaseCraft` - Vessel Registry

All vessels (satellites, starships, haulers) inherit from `Craft::BaseCraft`. Craft carry a full inventory and attachable BaseUnits via `HasUnits`.

**Key association:**
```ruby
has_many :base_units, class_name: 'Units::BaseUnit', as: :attachable, dependent: :destroy
```

### 2.4 `Units::Fabricator` - 3D Printing Units

Mk1-Mk3 fabricators from legacy docs `docs/architecture/units/3d_printed_fabricators.md` (frozen doc). The code implements a stub pattern — Fabricator extends BaseUnit with scaffolding for future extension:

| Method / Field | Status | Notes |
|----------------|--------|-------|
| `available?` | Implemented | Returns true if no Job exists with status pending/in_progress for this unit |
| `supported_parts` | TODO (placeholder comment) | Would read from `operational_data['supported_parts']` |
| `tick` | TODO (placeholder comment) | Would orchestrate fabrication jobs per tick |
| `perform_maintenance` | RETIRED / DO NOT USE | Placeholder method - never wired to any pipeline |

**Mk1-Mk3 registry (from legacy docs; JSON data paths are frozen ore):**
| Unit | Role | Blueprint path |
|------|------|----------------|
| Fabricator Mk1 | Entry-level, day-one ISRU. Consumes regolith -> panels, I-beams, basic structures | `data/json-data/blueprints/units/production/fabricators/3d_printed_fabricator_mk1.json` |
| Fabricator Mk2 | Improved throughput + material compatibility; requires Mk1 as component | `data/json-data/blueprints/units/production/fabricators/3d_printed_fabricator_mk2_bp.json` |
| Fabricator Mk3 | Autonomous, advanced composites + quantum electronics. Maximum throughput/efficiency | `data/json-data/blueprints/units/production/fabricators/3d_printed_fabricator_mk3_bp.json` |

### 2.5 `Units::Robot` - Mobile Autonomous Actors

Robots exist in two states:

| State | Location | Behavior |
|-------|----------|----------|
| **Crated Item** (dormant) | Inventory items (`inventory.units` or `InventoryItem`) | Static asset, no power draw, no identifier. Minimal metadata: `{name:, count:}` |
| **Active Unit** (live) | `base_units` table, attached to Settlement/Craft | Active AI participant, consumes battery, has identifier |

**Creation contract (strict - must pass all validations):**

| Attribute | Type | Requirement |
|-----------|------|-------------|
| `name` | String | Required - from blueprint (e.g., "CAR-300") |
| `identifier` | String | **Required at activation time** - generated as `ROBOT-XXXX` |
| `unit_type` | String | Always `"robot"` |
| `owner` | Polymorphic | Parent Settlement or Organization |
| `operational_data` | JSONB | Must contain `mobility_type` (`wheels`, `legs`, `treads`, or `hover`) |

**Robot model registry:**

| Model ID | Role | Key Visual Features |
|----------|------|---------------------|
| CAR-300 | Utility / Assembly | 6 wheels, 2 manipulator arms, orange/white |
| SMR-500 | Mapping / LIDAR | Compact, blue-glowing lenses, rotating turret |
| HRV-400 | Harvesting | Front scoop, large rear hopper, weathered metal |
| MRR-100 | Maintenance | Welding torch arm, tool-rack backplate |

**Active robot behaviors (via concerns):** `EnergyManagement` -> `BatteryManagement` -> `RechargeBehavior` (auto "Needs Recharge" below 20%) + `StorageOperations`.

---

## 3. Propulsion Unit Registry

All propulsion units must expose performance metrics in their `operational_data['performance']` block. **Required schema:**
- `nominal_thrust_kn` (Float) - primary acceleration physics force
- `isp_seconds` (Integer) - specific impulse for fuel consumption math
- `fuel_type` (String) - must match `GameConstants::RESOURCES`

Craft thrust is computed via:
```ruby
total_thrust = container.units.sum { |u| u.operational_data['performance']['nominal_thrust_kn'] || 0 }
```

**Propulsion registry (verified against code):**

| Unit ID | Name | Thrust (kN) | Fuel Type | Isp (s) | Notes |
|---------|------|-------------|-----------|---------|-------|
| `methane_engine` | Methane Engine | 2000 | Methane/LOX | 350 | Standard chemical rocket |
| `liquid_rocket_engine` | Liquid Rocket Engine | 845 | Kerosene/LOX | 311 | Legacy chemical rocket |
| `basic_engine` | Basic Engine | 1000 | Hydrazine | 300 | Small craft / maneuvering |
| `nuclear_thermal_engine` | Nuclear Thermal Propulsion | 900 | Liquid Hydrogen | 900 | Inner solar system operations |
| `fusion_drive_engine` | Fusion Drive | 2500 | Deuterium/He-3 | 5000 | Rapid interplanetary travel |
| `ion_thruster_engine` | Ion Thruster | 0.25 | Xenon Gas | 3000 | High-efficiency, low-thrust |
| `electromagnetic_capture_thruster_engine` | Electromagnetic Capture Thruster | 0.1 | Interplanetary Plasma | 10000 | Propellantless, long-duration |

> **Naming standard:** The term "Epstein Drive" has been purged from all active documentation for IP compliance. Fusion Torch Drive (`fusion_torch_engine`) is the canonical reference for fusion-class propulsion. All future documentation should use **Fusion Torch Drive** (`fusion_torch_engine`). In code, `methane_engine` remains the active reaction-propulsion baseline.

---

## 4. Job Model & Production Pipeline

### 4.1 `Job` - Production Task ORM

**Database:** `jobs` table.

| Attribute | Type | Description |
|-----------|------|-------------|
| `job_type` (enum) | material_processing / component_production / smelting / unit_assembly / resource_processing / environment_processing | Category of work |
| `status` (enum) | in_progress / ready_to_claim / claimed / failed / cancelled / pending | Current state |
| `completes_at` | DateTime | Scheduled completion timestamp (required for non-pending jobs) |
| `owner` | Polymorphic | Who owns the job |
| `settlement` | Settlement::BaseSettlement | Associated settlement |
| `blueprint` | Blueprint (optional) | Associated blueprint definition |


#### JobProcessorWorker — pending promotion and capacity (source-verified 2026-12-19)

The current `JobProcessorWorker#perform` runs two steps in order:

1. Process `Job` records already `in_progress`; when `completes_at <= Time.current`, update the status to `ready_to_claim`.
2. Promote eligible `pending` jobs into `in_progress` according to settlement capacity.

Promotion is grouped by settlement and `job_type`:

- Find settlement units whose `supports_job_type?(job_type)` is true.
- Sum their `max_concurrent_jobs` values to obtain capacity for that job type.
- Subtract the number of same-type jobs already `in_progress` at the settlement.
- Promote the oldest pending jobs first (FIFO), up to the available slot count.
- Set `start_date` and calculate `completes_at` from `operational_data['production_time_hours']`; missing, invalid, or nonpositive values fall back to one hour.

This is a **settlement/job-type capacity calculation**, not an explicit assignment of each job to a particular production unit. The `Job` model currently has no required `production_unit` association. Do not infer unit reservation, per-unit queues, resource locking, or parallel execution guarantees beyond the inspected count-based capacity check. The worker spec covers completion, FIFO promotion, capacity limits, timestamp calculation, fallback duration, and the no-capacity case.

**Operational-data blocker — source-verified (2026-12-19):** The `BaseUnit#job_types`, `#max_concurrent_jobs`, `#supports_job_type?`, and `#processing_type` readers are implemented, and the worker's pending-promotion logic is present. However, the current repository search finds `job_types` only in the model/spec and this documentation, not in the v1.3 template or production unit operational-data JSON files. The methods therefore default to `[]` for real units; `supports_job_type?` returns false, so no real unit contributes capacity and pending Jobs cannot be promoted by this path. The May 6 worker-capacity task is partially implemented; the v1.4 template/unit-data update remains an actual blocker. Do not describe pending-job promotion as operationally available until unit JSON declares supported job types and concurrency.

**Construction-job processing gap — source-verified (2026-12-19):** `JobProcessorWorker#perform` currently calls `process_jobs(Job)` and `promote_pending_jobs`; it does not call `advance!` on `ConstructionJob` or process `OrbitalConstructionProject`. The `ConstructionJob` example in `job_processor_worker_spec.rb` is commented out. The canonical Job System Mechanics Spec defines a separate progress/advance lifecycle for ConstructionJob, so do not infer that this worker currently advances surface construction jobs or orbital projects. A separate scheduled path would need to be located and verified before claiming those categories are processed automatically.

### 4.2 `BuildQueue` - Job Dispatch Queue

```ruby
class BuildQueue
  def self.add_job(player_id, blueprint_id, settlement_id = nil)
    BuildJob.perform_async(player_id, blueprint_id, settlement_id)
  end
end
```

This is a thin ActiveJob dispatch wrapper. The actual work runs in the `BuildJob` worker class.

---

## 5. Manufacturing Services (Verified Code Reality)

### 5.1 Core Manufacturing Service - `ManufacturingService`

**Path:** `galaxy_game/app/services/manufacturing_service.rb`

This is the **primary player-facing manufacturing entry point**. Called via `ManufacturingService.manufacture(blueprint_name, owner, settlement, count:)`.

**Pipeline (verified line-by-line):**

1. **Blueprint lookup** - via `BlueprintLookupService.find_blueprint(name)`
2. **License check** - if owner is a Player, checks `blueprints.find_by(name).can_manufacture?(count)`; returns error if exhausted
3. **Access check** - verifies settlement ownership or accessibility
4. **Cost calculation** - uses BOM from `required_materials`; computes via `NpcPriceCalculator.calculate_ask(settlement, material_name)` and `settlement.calculate_construction_cost(bom_cost)`

**OWNER-CONFIRMED COST AUTHORITY (2026-04-04):** Blueprint `cost_data` is a display/reference hint only; it is not the runtime manufacturing-cost source and does not need manual maintenance for each blueprint. Runtime construction cost is derived from the blueprint's `required_materials` BOM: price each material quantity using `Market::NpcPriceCalculator.calculate_ask(settlement, material_name)`, sum the BOM, then apply `settlement.calculate_construction_cost(bom_cost)`. This allows local production and current settlement-market conditions to affect the cost of the same design.

**Current implementation caveat:** `ManufacturingService` currently converts a nil ask price to `0.0` for that BOM line. This is a code fallback, not an economic rule that an unpriced material is free. `NpcPriceCalculator` normally falls back from market-based pricing to cost-based/Earth-import pricing when it has material data, but can still return nil when no defensible price is available. Missing-price behavior should be reconciled rather than silently treating an unpriced BOM input as zero cost.
5. **Affordability check** - `owner.can_afford?(construction_cost)`
6. **Job creation** - creates Job with `job_type: :unit_assembly`, status in_progress, `completes_at` set from blueprint's `production_data.time_hours`
7. **Material availability** - checks via `check_materials(settlement, required_materials, count, is_player)`

### 5.2 Component Production Service - `Manufacturing::ComponentProductionService`

**Path:** `galaxy_game/app/services/manufacturing/component_production_service.rb`

Higher-fidelity component production with ISRU chain support. Pipeline:

1. Validate printer capability against blueprint category
2. Resolve materials (with acceptable_types substitution logic)
3. Ensure materials via ISU chain trigger if missing
4. Consume from settlement inventory
5. Calculate production time (base_time x qty / printer_rate_multiplier)
6. Create Job with `job_type: :component_production` and full operational_data payload

On job completion: adds finished component + waste products to inventory, sets status to `ready_to_claim`.

### 5.3 Production Service - `Manufacturing::ProductionService`

**Path:** `galaxy_game/app/services/manufacturing/production_service.rb`

Full ISRU chain orchestrator with PVE/TEU cycle logic:

```
Raw regolith -> PVE (volute extraction) -> TEU cycles -> MaterialProcessing
-> 3D Printer cycle -> Final component
```

**Key constant:** `PVE_DATA = {input_processed_kg: 5.0, output_gases_kg: 0.05, output_water_kg: 0.10, output_inert_waste_kg: 4.85}.freeze`

Pipeline (transactional):
1. Calculate material requirements -> inert_req_kg = input_quantity x target_units
2. Determine PVE cycles needed
3. Consume raw_regolith from surface pile
4. Run TEU/PVE cycles -> yield water + gases + waste
5. Produce volatiles to inventory, inert waste to pile
6. Consume intermediate materials, produce final component
7. Return production report with byproducts

> **Owner-intent correction — 2026-12-27:** The PVE → TEU sequence and `PVE_DATA` water-yield description above are a legacy implementation snapshot, not the current intended resource-role model. The owner-confirmed design separates three pathways:
>
> - **TEU:** heats regolith feedstock, drives off volatile compounds as a mixed gas, and routes the volatiles to tank-farm/downstream processing.
> - **PVE:** a separate regolith-oxide processing system that provides the regolith-processing/O₂ pathway; it is **not** the downstream water-vapor recovery stage for PSR ice.
> - **PSR ice mining:** begins with the First Human Mission and requires dedicated mining, handling, processing, storage, power, and safety support. It is distinct from early regolith-based TEU/PVE operations.
>
> The implementation and retrieved unit data have not yet been reconciled to this intent. The current `Manufacturing::ProductionService` still uses hard-coded `PVE_DATA`, executes PVE cycles for both `:pve` and `:teu`, and reports water/gas/inert-waste outputs. The retrieved PVE Mk1 operational record likewise describes volatile extraction/sublimation and an H2O output. Treat these as implementation/data discrepancies, not as authority to redefine the intended roles. The current TEU Mk1 record describes raw-regolith heating and world-driven mixed-volatiles output, but does not specify hopper/feed dimensions or a PSR ice input contract. Do not infer PSR compatibility or modify JSON/code from this documentation note.

### 5.4 Unit Module Assembly Service - `UnitModuleAssemblyService`

**Path:** `galaxy_game/app/services/unit_module_assembly_service.rb`

Handles craft build-out from inventory items:
- `#build_units_and_modules` - creates a Craft::BaseCraft from a craft_item, looks up recommended_fit/recommended_units, applies modules to the craft
- `self.build_units_and_modules(target:, settlement_inventory:)` - class method that installs units/modules on a target craft

### 5.5 Craft Factory - `Manufacturing::CraftFactory`

**Path:** `galaxy_game/app/services/manufacturing/craft_factory.rb`

Class-level factory for building complete craft:
```ruby
CraftFactory.build_from_blueprint(
  blueprint_id:, variant_data:, owner:, location:
)
```

The factory reads `subcategory` first and otherwise `craft_type`, then applies only these special cases:
- Satellite mining / satellite -> `Craft::Satellite::BaseSatellite`
- Starship / heavy lander -> `Craft::Transport::HeavyLander`
- Fallback for everything else -> `Craft::BaseCraft`

A generic subcategory such as `harvester` or a rover designation does not select a specialized craft class. The current factory therefore creates RH-family craft as `Craft::BaseCraft`. The inspected production paths do not instantiate `Craft::Rover`; `Craft::Harvester` is used in tests and looked up by a job, but is not selected by the manufacturing factory.

### 5.5.1 Focused runtime trace — craft units and resource output (2026-12-09)

The focused call-path review establishes the following current behavior. These are implementation findings, not the desired long-term capability model.

**Unit installation and deployment**
- `HasUnits#add_unit` constructs `Units::BaseUnit` directly. It does not dispatch to `Units::Extractor` or another specialized unit class.
- The satellite-specific unit path selects `Units::Computer` for computer units and `Units::BaseUnit` for other unit types.
- `Manufacturing::UnitDeployment` also creates `Units::BaseUnit`; its additional setup for selected unit types does not instantiate `Units::Extractor`.
- `apply_unit_effects` leads to `recalculate_stats`. The inspected `BaseCraft#recalculate_stats` aggregates mining GCC/hour from computer units and GPU rigs; it does not activate extraction or surface-construction rates from installed units.
- Consequently, the presence of extraction-rate metadata on an installed unit does not, by itself, make that unit produce material. The reviewed install/deployment paths do not instantiate `Units::Extractor`.

**Craft-level resource output**
- `BaseCraft#input_resources` and `#output_resources` read nested `operational_data.resources.input_resources` and `operational_data.resources.output_resources`.
- The RH third-pass output list is at the top level, so the current `BaseCraft#output_resources` accessor returns an empty list for those records.
- The review found no EngineV2 mission task or continuous simulation loop consuming craft-level `BaseCraft#output_resources` to generate production. The inspected `Craft::Harvester#extract_resources` path updates inventory directly, but the manufacturing factory does not create that class for RH.

These findings do not establish that a new extractor class, a new production service, or a physical material-movement simulation is required. First identify the intended operation and check whether an existing capability/job/inventory path can represent it.

### 5.5.2 Focused chassis/variant lookup recheck — 2027-01-01

**Source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. Static source review only; no local HLT manifest/blueprint/variant files, Rake task, or test was executed.

- `CraftFactory.build_from_blueprint` validates the supplied `blueprint_id`, but the inspected method does not use the returned blueprint afterward or persist the argument as a chassis identifier. It chooses craft data from the supplied variant's craft ID, then variant ID, then the current fallback `gcc_mining_satellite_mk2`, and deep-merges the variant data into that craft data.
- `BaseSatellite#default_blueprint_id` remains `generic_satellite`. Mass and ports are not simple default-only lookups: their concerns first read `operational_data.physical_properties.empty_mass_kg` and `operational_data.ports`, respectively, then fall back to the default blueprint. `HasConstructionCosts#get_blueprint_purchase_cost` uses the default blueprint directly.
- `BaseCraft#blueprint_ports` is a separate docking-port path: it reads `operational_data.blueprint_ports` and otherwise supplies `default_port`; `has_available_docking_port?` uses this path rather than `HasBlueprintPorts#get_ports_data`.
- `Craft::VariantManager` is called by `BaseCraft#load_variant_configuration`, `#change_variant`, and `#available_variants`. The inspected factory does not call it; it merges the caller-supplied `variant_data` directly. Variant configuration and factory construction are distinct paths until their callers are reconciled.
- `LaunchPaymentService` uses the craft's `calculate_mass` when available; its manual fallback checks `operational_data.blueprint_id` before `default_blueprint_id`. Trace the branch actually reached for each craft class.
- The current `hlt_prototype_bootstrap.rake` remains a scaffold: its satellite ID defaults to the placeholder `gcc_comms_satellite`, and the task prints BUILD messages/comments instead of creating the HLT or satellite. It does not call `CraftFactory`. The legacy `gcc_mining_sat.rake` calls the factory with an older manifest, then overwrites the created craft's operational data with `crypto_mining_satellite_data.json`; it is not the current HLT Prototype build path.
- The effective data root defaults to `Rails.root/app/data`; checked-in Compose files mount repository-root `./data/json-data` there. That host data directory is ignored by Git and its HLT manifest, blueprint, and variant contents were not available in this remote review.

This source note corrects the earlier shorthand that mass, ports, and construction costs all use the default blueprint in the same way. The exact current Mk1/Mk2 identifiers and fit remain owner/data questions. Do not rename IDs, add aliases, or change chassis selection from this review.

### 5.6 Orbital Shipyard Service - `Construction::OrbitalShipyardService`

**Path:** `galaxy_game/app/services/construction/orbital_shipyard_service.rb`

Manages orbital mega-craft construction at stations:
| Method | Purpose |
|--------|---------|
| `create_shipyard_project(blueprint_id)` | Creates an OrbitalConstructionProject (status: materials_pending) |
| `self.deliver_materials(station, material_type, qty, source_settlement)` | Distributes materials across active projects |
| `self.update_construction_progress` | Advances all in_progress projects |
| `self.complete_project(project)` | Marks completed, spawns craft at station |

> **NOTE:** `create_shipyard_project` class method is partially stubbed. The instance method works; the class-level `create_shipyard_project(station, blueprint_id)` has a minimal stub with intent-unknown warning. See section 7 OPEN items.

### 5.7 Blueprint Material Generator - `BlueprintServices::MaterialGenerator`

**Path:** `galaxy_game/app/services/blueprint_services/material_generator.rb`

Procedural material cost generation:
```ruby
MaterialGenerator.generate_material(material_data)
# produces: id, name, type, description, weight (kg), storage config, source, reprocessing
```

Reads from base template at `GalaxyGame::Paths::TEMPLATE_PATH.join('base_material.json')`.

### 5.8 Byproduct Manufacturing Service

**Path:** `galaxy_game/app/services/manufacturing/byproduct_manufacturing_service.rb`

Handles secondary product streams from primary manufacturing jobs (waste recovery, byproduct valorization).

---

## 6. Blueprint Lookup & Dependency Services

### 6.1 `Lookup::BlueprintLookupService`

Sole source of blueprint definitions across the system. Called by every manufacturing service for catalog data lookups.

### 6.2 `BlueprintDependencyGenerator`

**Path:** `galaxy_game/app/services/blueprint_dependency_generator.rb`

DAG resolver for blueprint dependency graphs. Dynamic resolution with caching - trees re-resolve only on catalog changes. Trade-off: stale-cache risk vs load-time rigidity.

### 6.3 Other Lookup Services

| Service | Purpose |
|---------|---------|
| `Lookup::CraftLookupService` | Craft catalog lookups (used by CraftFactory) |
| `Lookup::UnitLookupService` | Unit catalog lookups (used by HasUnits, UnitModuleAssemblyService) |
| `Lookup::ModuleLookupService` | Module catalog lookups |
| `Lookup::RigLookupService` | Rig catalog lookups |

### 6.4 `AIManager::ProductionManager`

**Path:** `galaxy_game/app/services/ai_manager/production_manager.rb`

AI-driven production scheduling - reads blueprint yields and dependency DAGs to allocate labor/energy across settlement production lines.

---

## 7. Unit Attachment via HasUnits Concern

**Path:** `galaxy_game/app/models/concerns/has_units.rb`

The `HasUnits` concern provides craft-level unit management:

```ruby
has_many :base_units, class_name: 'Units::BaseUnit', as: :attachable, dependent: :destroy
```

| Method | Purpose | Verification |
|--------|---------|-------------|
| `add_unit(unit_blueprint_id)` | Creates a new BaseUnit from blueprint ID, validates max_units and compatible_unit_types constraints | Active code |
| `install_unit(unit)` | Attaches an existing unit to this craft | Active code |
| `_apply_unit_effects(unit)_` | Applies any operational effects from the attached unit | Active code |

---

### Compatibility metadata versus installation validation — verified source snapshot (2026-12-11)

The similarly named compatibility fields have different current behavior:

- Blueprint `compatible_units` is read by `BlueprintDependencyGenerator` to enumerate unit dependencies and by `SkimmerCyclerHandshakeService#identify_vessel_variant` as one heuristic for vessel identification. It is not a universal unit-installation validator.
- `HasUnits#add_unit` checks `operational_data.compatible_unit_types`, when that field is present. It does not read the blueprint's `compatible_units` field.
- `Craft::Satellite::BaseSatellite#build_units_and_modules` and `factory_refit!` create components from the craft's recommended configuration directly; those paths do not pass through `HasUnits#add_unit` or validate the blueprint `compatible_units` list.

Therefore, the old mismatch between the generic satellite's `compatible_units` list and the legacy crypto-mining data's recommended battery fit did not establish a runtime installation blocker. Do not add `satellite_battery` to the generic blueprint solely to repair that historical mismatch. The current small Mk1 GCC-mining/communications platform is a separate design from the oversized generic satellite deferred to Mk2; assess its actual blueprint interfaces and selected fit directly.

**Boundary:** The source snapshot establishes which fields the inspected methods read; it does not prove that every installation path enforces a complete physical-compatibility contract. The intended blueprint/fit relationship remains governed by the design rules above. No runtime test was run for this documentation update.

## 8. Mission Manifest & Unit Seeding

**Harvested from:** `docs/architecture/units/manifest_integration.md` (frozen doc)

The `mission_manifest` defines initial deployment state:
- **Active units** in `craft.installed_units` - have immediate operational requirements (fuel, power, port connections)
- **Crated units** in `inventory.units` - dormant items awaiting unpacking via UnpackingService

**Robot unpacking protocol:**
1. Attributes merged from `data/json-data/blueprints/units/robots/` directory
2. Robots created as independent BaseUnit instances attached to Settlement (not a specific port)
3. Identifier generated at activation moment, not during manifest creation

---

## 8.1 Cross-Platform Component Reuse

> **ESTABLISHED INTENT — 2026-11-28**

GalaxyGame uses a shared hardware catalogue across craft, settlements, stations, and other compatible structures. A unit, module, rig, or other component may be designed initially to solve a particular craft's mission or engineering requirement, but that origin does not make the component exclusive to that craft.

- **Design for the mission; engineer for reuse.** A custom component developed for a specialized platform such as Atlas becomes a candidate for the shared catalogue. Other craft, settlements, stations, or structures may use it when their requirements and interfaces are compatible.
- **Reuse existing hardware where suitable.** Different platforms may have distinct blueprints, dimensions, structural arrangements, and operational configurations while sharing common units, modules, rigs, and component designs.
- **Custom does not mean craft-exclusive.** A new component may be specialized in capability or scale, but it should not be duplicated merely because another host needs it. Evaluate whether the existing design can serve that host first.
- **Compatibility remains meaningful.** Reuse is conditional on the host's mounting points, ports, power/data/resource interfaces, structural limits, operating environment, and required performance. A component is not assumed to fit every platform; a larger or modified variant may be justified where the engineering requirements differ.
- **Keep platform identity separate from equipment identity.** Craft blueprints define the host platform and its available interfaces; operational data defines the installed configuration. Shared hardware does not require different craft to share a chassis or mission role.

The Atlas moon-relocation platform and the smaller Asteroid Relocation Tug illustrate this approach: they remain distinct craft with different mission envelopes, but may draw from the same hardware catalogue and contribute new reusable components to it. The Mining/Industrial Cycler's recorded hardware harmonization with the Atlas Tug is an existing example of cross-platform commonality.

This is an owner-confirmed design principle, not a claim that every proposed component or compatibility relationship is already implemented or validated in code. Specific component interfaces, compatibility rules, and any required variants must be established during engineering.

---

## 9. Active vs Target Design Map

### VERIFIED ACTIVE - Fully wired to live code

| Component | Location | Status |
|-----------|----------|--------|
| Blueprint model + schema | `app/models/blueprint.rb` | Active - validates presence, efficiencies, licensed runs |
| BaseUnit model + lifecycle | `app/models/units/base_unit.rb` | Active - persistence contract, operational_data, all hooks verified |
| Fabricator unit | `app/models/units/fabricator.rb` | Stub scaffold - `available?` works; extension plan is TODO |
| Job model + enums | `app/models/job.rb` | Active - 6 job types, 6 statuses, all validations verified |
| BuildQueue dispatch | `app/models/build_queue.rb` | Active - thin ActiveJob wrapper |
| ManufacturingService (player-facing) | `app/services/manufacturing_service.rb` | Active - full pipeline: lookup -> license -> cost -> materials -> job creation |
| ComponentProductionService | `app/services/manufacturing/component_production_service.rb` | Active - ISRU chain support, substitution logic, waste products |
| ProductionService (ISRU orchestrator) | `app/services/manufacturing/production_service.rb` | Active - full PVE/TEU cycle transactional pipeline |
| UnitModuleAssemblyService | `app/services/unit_module_assembly_service.rb` | Active - build-out from inventory items, recommended_fit application |
| CraftFactory | `app/services/manufacturing/craft_factory.rb` | Active - satellite and heavy-lander special cases; all other craft default to BaseCraft |
| OrbitalShipyardService (instance) | `app/services/construction/orbital_shipyard_service.rb` | Active - project lifecycle; class method `create_shipyard_project(station, blueprint_id)` is stubbed |
| BlueprintMaterialGenerator | `app/services/blueprint_services/material_generator.rb` | Active - procedural material generation from templates |
| BlueprintLookupService | `app/services/lookup/blueprint_lookup_service.rb` | Active - sole catalog source |
| BlueprintDependencyGenerator | `app/services/blueprint_dependency_generator.rb` | Active - DAG resolver with caching |
| AIManager::ProductionManager | `app/services/ai_manager/production_manager.rb` | Active - AI production scheduling |
| HasUnits concern | `app/models/concerns/has_units.rb` | Active - unit attachment on craft; `add_unit` creates BaseUnit directly, not capability-specific subclasses |

### RETIRED / DO NOT USE

| Component | Location | Notes |
|-----------|----------|-------|
| Fabricator Mk3 (as standalone model class) | Legacy docs only | Never implemented as a separate Ruby class |
| `perform_maintenance` | `units/fabricator.rb` placeholder comment | Dead stub - no callers anywhere in codebase |

### OPEN - Needs Owner Confirmation

| Item | Location | Description |
|------|----------|-------------|
| OrbitalShipyardService class method stub | `app/services/construction/orbital_shipyard_service.rb` | `create_shipyard_project(station, blueprint_id)` has a minimal stub with intent-unknown warning - needs owner implementation |
| Fabricator extension plan | `units/fabricator.rb` comments | Extension plan (energy management, resource processing) is unimplemented - Mk1-Mk3 defined only in legacy docs + JSON data |
| Degradation / wear metrics | No active code | Open question: blueprint property vs instance property (no implementation exists either way) |

---

## Component quantity/unit contract — focused source recheck 2027-01-01

**Source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. Static source/schema/spec review only; no local liner JSON or tests were accessed/executed.

- `Manufacturing::CostCalculator` reads `required_materials[*].amount`, multiplies by the supplied material price, and labels the breakdown as kg and GCC/kg. It ignores a per-entry `unit`. Its `components` fallback accepts `quantity_kg` or generic `quantity`, but still reduces both to an amount treated as kg.
- `Manufacturing::AssemblyService#check_material_availability` compares required amount directly with summed `Item.amount` for matching name/owner. It does not use a unit, filter by `material_type`, convert mass/count, or accept the CostCalculator's `components` fallback. Its FMV purchase path multiplies the raw amount by `Market::NpcPriceCalculator.calculate_ask`, documented as GCC/kg.
- `Blueprint#materials` returns only each required-material amount, dropping unit. `BlueprintLookupService` returns raw blueprint JSON without a common amount/unit normalization layer.
- `Item.amount` is a decimal with no dedicated unit column. `metadata` can contain arbitrary JSON but no standard unit is enforced. `Inventory` sums amounts by item name; `Item#total_weight` multiplies item-property weight amount by inventory amount without reconciling a declared amount unit.
- Current specs show the gap: CostCalculator fixtures include `unit: "kilogram"` but do not test unit behavior; AssemblyService and Blueprint specs exercise amounts without units; Item specs include per-item weight units but do not test inventory amount conversion. No tests were run.
- The actual data root defaults to `Rails.root/app/data`; checked-in Compose files mount repository-root `./data/json-data` there. The host data directory is Git-ignored, so current RS-100/liner BOM values and provenance were not available in this review.

This is a cross-service contract gap, not a decision that all BOM amounts should be kilograms. Keep the liner's material recipe, 5%/7% waste interpretation, efficiency, production time, and research gate unresolved. The [Material Data and Reference Pricing](material_data_and_pricing.md) page owns reference-price and BOM-mass methodology; do not duplicate its broader EAP/transport policy here. Keep the RS-100 modular chassis and optional microwave-sintering attachment as separate workstreams from this liner quantity/unit review.

## 10. Cross-References

| Page | Relationship |
|------|--------------|
| [Material data and reference pricing](material_data_and_pricing.md) | Material definition provenance, reference pricing, and BOM mass consistency |
| [HLT Prototype demonstration](hlt_prototype_demonstration.md) | Prototype-specific use of shared equipment, fit, inventory, and build conventions |
| [Small satellite platforms](small_satellite_platforms.md) | Reusable satellite platform and installed-configuration direction |
| [Station construction options](./station_construction_options.md) | Station-level assembly pipeline; consumes blueprints as input modules |
| [System blueprints (astronomy)](../astronomy/system_blueprints.md) | StarSim initialization - distinct from constructible-unit schemas documented here |
| [AI Manager logic](../logistics/ai_manager_logic.md) | AI scheduling consumes blueprint yields and dependency DAGs to drive production decisions |
| [Status and gaps](../status_and_gaps.md) | Tracks wiki coverage posture; this page fills the unit/blueprint gap |
| [ISRU fabrication chain](../technical/isru_fabrication_chain.md) | Downstream ISRU material processing feeds into manufacturing pipelines |

---

## 11. Section Status

> **Code-grounded.** All sections in section 2 through section 9 are verified against live code inspection. Legacy doc citations carry authority only for naming conventions and design intent that has no code equivalent. See section 9 for the active vs target design map.


## Visual representation boundary — ESTABLISHED INTENT (2026-12-11)

Blueprints and visual definitions are separate authorities. Blueprint JSON remains the source for object identity and engineering/gameplay facts: dimensions, mass, materials, components, interfaces, manufacturing requirements, and supported variants where defined. Operational-data JSON remains the separate source for initial runtime configuration and operating defaults. Visual Definition/profile documents and render templates translate those authoritative inputs into appearance and requested representations; prompts and generated-asset paths do not belong inside blueprint manufacturing or operational fields.

Do not add the July 2026 proposal's generic visualization or assets sections to blueprint records as a schema-v2 requirement. In particular, do not duplicate blueprint facts, operational properties, simulation effects, recipes, or location availability inside visual metadata. Keep blueprint_id distinct from visual asset_id; the general mapping between them remains an explicit open contract documented in [Catalog, Blueprint, and Visual Assets](../ui/06_catalog_blueprint_and_visual_assets.md). The old v2 review task's proposed visualization/assets JSON blocks and migration plan were not adopted.
