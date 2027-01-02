---
title: Settlement Infrastructure
category: Infrastructure
status: LIVE (design intent + code-verified note + draft direction + open items)
last_updated: 2027-01-01
---

# Settlement Infrastructure

> **Code Alignment Status:** `PARTIALLY IMPLEMENTED`  
> *Last Audited:* 2026-11-01  
> *Audit Summary:* The settlement models, `Settlement::OrbitalSettlement` and the structure types listed under *Verified against code* exist. The `Settlement::SpaceStation` and `Settlement::OrbitalDepot` classes are retired in code; stations and depots remain part of the game as `Structures::OrbitalStructure`. A structure can be part of an orbital settlement, but a depot with no residents is not necessarily a settlement. The tier rules, governance, sphere of influence, absorption and life support requirements under *Direction* are not implemented.

> **How to read this page.** *Design Intent* is the agreed design. *Verified against code* records what the codebase does today (checked at commit `c5f0d9e`, 2026-10-29); where the two differ, the code section is current behavior and the intent stands until the owner changes it. **Terminology:** *Settlement* (capital S) is the unit that exists at every tier (the game model); *settlement tier* is one of its tiers. *Direction under discussion* is the owner's working thinking on tiers, not yet final. *OPEN* lists items with no source in the docs or the code; they are not decisions.

---

## Design Intent

A **Settlement** is the core administrative, economic, and population unit in Galaxy Game. It manages population, economy, contracts, and jurisdiction, and can encompass multiple physical structures, both natural and artificial. Settlements can exist on planetary surfaces, within natural features (lava tubes, craters), or in orbit (e.g., the L1 Gateway).

### Key Principles

| Principle | Intent |
|-----------|--------|
| **Separation of Concerns** | Settlements are not structures. They are administrative entities that can contain or be hosted within one or more structures. |
| **Structures as Assets** | Structures (natural or artificial) are physical assets that provide shelter, storage, or operational capacity to a settlement. |
| **Blueprint-Driven Expansion** | Artificial structures are constructed from blueprints and can be added to a settlement as it grows. |
| **Natural Features** | Settlements can be hosted in natural features (lava tubes, craters) or artificial structures (worldhouses, space stations, depots). |

> **Related:** For how settlements evolve across game phases — first foothold requirements, expansion gates, and tier progression — see **[Settlement Progression & Footholds](../player/settlement_progression_and_footholds.md)**.
>
> **Related:** For surface / near-surface habitat options that complement ground-plan settlement infrastructure (a thought exercise on dome habitats) — see **[Surface Habitat Options](./surface_habitat_options.md)**.
>
> **Related:** For settlement-level coordination of useful heat, heat pumps, thermal storage, and heat rejection, see **[Settlement Thermal Management](./settlement_thermal_management.md)**.
| Separation of concerns | Settlements are administrative entities, not structures. They contain, or are hosted within, one or more structures. |
| Structures as assets | Structures (natural or artificial) are physical assets that provide shelter, storage, or operational capacity to a settlement. |
| Blueprint-driven expansion | Artificial structures are built from blueprints and added to a settlement as it grows. |
| Natural features | A settlement can be hosted in a natural feature (lava tube, crater) or an artificial structure (worldhouse, station, depot). |

### Working design concepts — shared infrastructure and local supply under validation

These are concepts being built out and tested through the Luna, LEO, and L1 deployments. They are not a finalized taxonomy or a claim that every existing schema and runtime path already supports them. The working expectation is that most of the infrastructure can be represented by capabilities GalaxyGame already has; concrete deployments will reveal what is missing.

The broad pattern is intended to apply across worlds and settlements:

- **Local production first:** Each world produces the bulk materials and components its resources, industry, and infrastructure allow it to produce.
- **Import the gaps:** Components and capabilities that cannot be produced locally are imported. In the initial Sol buildout, Luna is expected to supply bulk materials and large structural components, while Earth supplies fine electronics, processors, sensors, precision instruments, and other specialized components.
- **Shipyards assemble and repair:** A shipyard is a structure with storage, robots, and supporting assembly hardware. Robots use that hardware to assemble spacecraft from supplied components or repair existing craft. The shipyard does not manufacture the parts; that work belongs to local industry and the wider supply chain. Assembly and repair use the same basic hardware.
- **Depots supply fuel:** A depot stores fuel and makes it available to visiting or based spacecraft. Fuel storage and supply are distinct from shipyard assembly and repair.
- **Shared infrastructure where compatible:** Facilities and supporting equipment can be reused across surface settlements, lava tubes, and orbital environments where their physical, environmental, and interface requirements allow. The enclosing structure and local conditions may differ.

A shipyard and depot may be separate structures or capabilities accommodated within a larger station; their physical arrangement is something the LEO and L1 buildouts will help validate. Likewise, an orbital settlement may consist of one station or group multiple structures; a single-station settlement remains a valid working model.

A large orbital design such as a Stanford Torus is a useful planning reference for an enclosing structure and its environment. Its internal facilities and operational capabilities should be considered in the same common settlement context, rather than assumed to require an orbital-only equipment ecosystem.

The physical blueprint, operational fit, and installed configuration remain distinct concepts: the blueprint describes the physical structure; operational data describes a recommended fit; and the actual installed contents depend on what has been supplied and assembled. Whether current templates, loaders, validators, and runtime paths support every proposed relationship remains to be checked.

### Reusable facility shells and configurable use — established design intent (2026-12-11)

The settlement infrastructure model uses a **shared catalog of generic physical facility/building shells**. These are reusable structures, not purpose-locked modules. The shell establishes the physical envelope and constraints; its current use is determined by the operational configuration and the units installed within it.

This is a size-based physical catalog, not a list of fixed-purpose building types. The current working size classes are:

| Size class | General physical role | Illustrative uses (not restrictions) |
|------------|-----------------------|--------------------------------------|
| **Compact** | Small, specialized facility footprint | Small support, control, or service facilities |
| **Small** | Basic facility or workshop | Workshops, small production and support spaces |
| **Medium** | General-purpose facility | Shared services, research, biological or utility facilities |
| **Large** | Substantial building-scale facility | Apartment buildings, hospitals, hotels, research buildings, and community facilities |
| **Commercial** | Larger service, office, retail, or mixed-use building | Offices, shopping, substantial services, and larger mixed-use buildings |
| **Industrial** | Heavy-duty production and processing building | Smelting, refining, resource processing, and other heavy industrial operations |

These classes provide a common planning vocabulary for estimating physical scale and construction requirements. They are not rigid capacity bands or a claim that every example has one mandatory size. A function may occupy one building, several buildings, or a different size class as settlement needs and engineering constraints dictate. Large and Commercial may overlap in use; Commercial identifies a useful building-scale category for service, office, retail, and mixed-use arrangements, not a restriction on what can be housed there.

**Residential and mixed-use describe functions, not additional size classes.** The same applies to medical, agricultural, life-support, recreation, manufacturing, logistics, communications, power, storage, and other operational roles. These uses can be accommodated in whichever shell has suitable space, capacity, interfaces, environmental controls, structural limits, and safety provisions. A hospital or apartment building is therefore an example of a possible Large building, not a special mandatory blueprint family.

#### Separate physical design from operational use

- **Physical blueprint:** defines what is built — dimensions, footprint, height, mass, construction materials and requirements, structural capacity, physical interfaces, environmental envelope, and safety constraints.
- **Operational data:** describes how the structure is intended or configured to operate — its role, recommended or installed unit fit, operating requirements, resource inputs and outputs, and relevant operating modes.
- **Installed instance state:** records what equipment is actually present, connected, available, damaged, or operating. A recommended fit is not proof that the units have been installed.
- **Units:** perform the facility's work. Different unit combinations can give compatible shells different operational purposes.
- **Modules and rigs:** modify compatible units or craft. They are not direct fittings for a settlement, worldhouse shell, station, or facility building.

A blueprint's name or original example use must not permanently lock the physical shell to that use. A building may be repurposed or reconfigured when the replacement use fits its physical and environmental limits. Operational configuration should determine the current use rather than creating a separate physical blueprint for every possible role.

The physical blueprint is the authoritative source for dimensions and mass. Operational data should not introduce a conflicting second physical definition. If an existing data template or loader requires duplicated physical fields, those values must remain synchronized until the schema and runtime contract can be reviewed; this design intent does not assume that the current schema already enforces the separation.

#### Reuse across settlement environments

The same facility catalog and equipment model is intended to apply on planetary surfaces, inside lava tubes or other enclosures, and within orbital stations or worldhouses. The environment and enclosing structure impose different constraints — for example, pressure, radiation protection, thermal control, structural loads, access, and utility connections — but do not require a separate infrastructure taxonomy for every location.

A Stanford Torus or other worldhouse is an **enclosing structure**. It provides the large-scale environment in which separate buildings and facilities can be placed. The facilities inside it remain ordinary structures from the shared catalog, hosting units and operational configurations; they are not Torus-specific modules. The same facility concepts can also be used in lunar surface settlements and lava tubes when their requirements are compatible.

**Status:** This records the current owner-confirmed design direction. The six size classes are a working catalog for planning, not finalized numeric dimension or capacity thresholds. The example blueprint drafts are provisional and remain open to independent review and tuning. Schema compatibility, unit-fit validity, and runtime behavior must be checked separately before treating the draft data as deployable.

#### DRAFT INTENT — Computing facilities and server farms (owner, 2027-01-01)

A server farm is a **use of the shared generic facility shells**, not a special building type. Its role is determined by the computing units installed in a suitable facility. The facility provides the physical space and supporting environment; the installed units provide the computing capacity. Different compatible computing-unit types may be used, including computing clusters, mainframes, and quantum arrays. The mining system must not depend on one particular unit type or blueprint name.

A Settlement needs computing power to operate. Computing capacity beyond the Settlement's own requirements may be allocated to GCC mining. The server-farm role therefore comes from the installed computing fit and available capacity, not from a dedicated server-farm structure.

This is draft design intent for tuning and testing, not a claim that these facilities or their computing and mining behavior are implemented.

**OPEN — computing facility definition and tuning**
- How the existing `server_farm` blueprint, currently defined as a computer unit blueprint, fits this design in which a server farm is a use of a generic facility shell.
- Each computing unit's capacity, running power, heat output, and mining rate.
- Facility unit slots, power limits, and cooling limits.
- The computing capacity required for a Settlement to operate.
- Whether quantum units can mine GCC or are limited to research and simulation.
- Prices and economic payback.
- Whether `production_data.power_consumption_kw` in existing computer blueprint proposals describes manufacturing power or running power. Its meaning is unclear and must remain open until verified.

Existing computer blueprints are proposals, not confirmed specifications; their numerical values remain provisional.


### Equipment reuse, salvage, and field rigging — established design intent (2026-12-11)

Equipment is not permanently restricted to the craft, structure, or original role for which it was designed. A tank built for a spacecraft, for example, may later be installed in a surface facility, warehouse, depot, or another compatible host. Original application describes the equipment's design and history; its condition and compatibility determine whether it can be reused elsewhere.

This applies throughout the equipment lifecycle:

- **Recover and reuse:** Functional units, tanks, engines, power systems, life-support equipment, computers, and other components can be removed from a craft or structure and installed in another compatible application.
- **Repair or refurbish:** Damaged equipment may be repaired or refurbished before reuse when its condition and available capabilities allow.
- **Recycle:** Equipment that cannot reasonably be reused can be broken down and its recoverable materials returned to the production and construction supply chain.
- **Salvage in the field:** Damaged, abandoned, retired, or decommissioned craft and structures can be salvaged where they are. Recovered equipment and materials can support local repairs, construction, refitting, or fabrication rather than requiring everything to be shipped away or manufactured new.

For example, the prototype HLT may complete its Luna mission and never return to Earth. When it is retired, it can be disassembled at Luna. Its tanks, storage equipment, power systems, and other serviceable parts can be reused in settlement facilities or other craft; damaged or unsuitable parts can be repaired, refurbished, or recycled. This is a normal part of the intended resource and infrastructure lifecycle, not a special exception for the HLT.

#### Rigging as an engineering system; rig ports as one use

**Rigging is the broader engineering activity and capability; a rig port is only one way to support it.** The design is not built around ports, and rigging is not limited to installing a predefined upgrade into a socket. It includes adapting, modifying, combining, reinforcing, mounting, or reconfiguring equipment so that it can perform a task or work in a different application. Some adaptations may produce a discrete, removable rig; others may be direct field modifications or temporary workarounds and need not involve a rig port or a standardized rig item at all.

The **rig port** is the part specifically informed by the EVE Online fitting analogy: a generic compatible interface on a host that allows a separate rig assembly to be installed. We borrowed that useful interface idea, not EVE's complete rigging model. A port is therefore an optional installation mechanism within the wider system, not the definition, prerequisite, or limit of rigging.

Where a host has a suitable rig port, **rigs are separate installable items** that modify the behavior or capabilities of that compatible host unit or craft. The host must meet the rig's physical, operational, and safety requirements. Rigs may be standardized manufactured items, custom assemblies, or field-built solutions where the available parts and engineering capabilities allow.

Rigs may be obtained as completed items or constructed by the player or AI Manager. Construction does not have to happen only in a large factory or shipyard. Where suitable materials, recovered components, tools, skills, and supporting equipment are available, rigs may be fabricated or assembled in the field. Salvage can therefore become direct input to local rig construction and refitting. More broadly, field rigging can adapt available equipment even when the result is not a formal installable rig.

The real-world idea of **jury-rigging** is relevant here: people adapt available parts and equipment to produce a workable solution under the circumstances. GalaxyGame's design draws on real-world engineering practices such as field modification, repair, salvage, improvised mounting and connections, and in-situ fabrication. EVE is a useful comparison for the narrower idea of fitting a separate upgrade through a generic port, but GalaxyGame is not intended to copy EVE's exact rig system or confine rigging to that mechanic. A field-built or jury-rigged solution may have different quality, reliability, performance, safety, or maintenance implications from a standardized manufactured rig; the precise gameplay rules remain to be defined.

Keep the distinctions clear:

- **Rigging:** the broader activity/system of adapting or modifying equipment for a task or application. It may or may not produce a separate rig item.
- **Rig port:** one optional generic interface for installing a compatible, separate rig on a host.
- **Rig:** a discrete installable assembly that modifies its compatible host.
- **Manufacturing or field-support equipment:** the tools, units, and facilities used to fabricate, adapt, install, or repair equipment and rigs.
- **Salvage:** recovered equipment and materials that may be reused directly, adapted, refurbished, or recycled.

The same principle applies to modules and other recoverable equipment: fittings are not permanently bound to the host on which they first appeared. They can be removed, transferred, adapted, and reused when compatibility and condition permit.

#### Example: craft-mounted solar equipment and field installation

The HLT prototype's four-panel solar arrangement illustrates the distinction between rigging activity and asset classification. A passive support frame with four mounting points is a **component**: it has no active behavior or operational data and is not itself a unit, module, or rig. The four solar panels are separate power-generating equipment. CAR robots mount the frame to the craft, attach the panels, wire them in series or parallel as required, and connect their output to the craft through a **unit port**. The unit port is an electrical interface, not a rig port.

The robots are performing the rigging and installation work; that does not turn the frame into a rig. The panels and compatible supporting components can later be recovered and reused, or similar arrangements can be made from recycled or locally harvested materials where suitable. After landing, the panels can also provide supplemental power to a CAR-mounted system while permanent settlement power infrastructure is being established. This example is intended to prevent the broader rigging concept from being reduced to a formal item installed through a rig port.

**Status:** This records established design intent. It does not claim that every salvage, disassembly, field-modification, field-fabrication, rig-quality, or transfer mechanic is implemented in the current runtime. Those behaviors require separate implementation and validation.

---

### Natural vs. Artificial Structures

- **Natural:** lava tubes, craters, canyons (worldhouse pattern).
- **Artificial:** space stations, depots, worldhouses.
- Both attach to a settlement through its structures.

**Direct geological-feature settlement association — source-verified (2026-12-19):** The `adapted_features` table already has `settlement_id` and `settlement_type`, and `CelestialBodies::Features::BaseFeature` declares a polymorphic optional `settlement` association. However, `LavaTube` and `ExcavatedCavity` currently override that association with `class_name: 'Settlement::BaseSettlement'`, so those subclasses cannot directly associate an `OrbitalSettlement`. `BaseFeature#establish_settlement!` also writes `settlement_id` without setting `settlement_type`. The April 12 task proposing polymorphic subclass associations was marked BACKLOG despite being stored under `completed/`; it was not implemented in the inspected source. This is an unresolved direct-association gap for orbital settlements inhabiting converted geological features. It does not prevent a settlement from linking to a `Worldhouse` structure, so keep the feature's direct host association distinct from the structure's settlement association. No code or schema change was made.

### Orbital Settlements

An orbital settlement (e.g., the L1 Gateway) is one Settlement grouping its associated structures. It may contain several peer structures—such as a station, shipyard/repair structure, and cargo/refueling structure—or it may consist of a single space station. A single station can therefore be a valid orbital settlement; multiple stations or peer structures are not required.

**ESTABLISHED INTENT (owner, 2026-11-03):** Space stations and orbital depots are part of the game, but they are represented as `Structures::OrbitalStructure`, not as separate settlement classes. The reason for the change: a space station is just a structure, and treating it that way keeps the organization simple, because an orbital settlement then has many structures in the same way a surface settlement does. **Not every orbital structure is part of a settlement:** the Earth LEO depot is an orbital structure that is not in a settlement. It works like a gas station: outgoing craft refuel there, and incoming craft dock and unload their extra fuel there instead of carrying it back to Earth. The exchange happens through the market: craft buy and sell items while docked, and fuel is one of those items. This part of the design is still being refined and is untested in places.

**DIRECTION (owner, 2026-11-03):** The structures of an orbital settlement are not physically connected to each other, unlike the buildings of a surface settlement. The market system may need to change so that a market works **per structure** when the structures are not connected. This is a known gap in the current code, where a market belongs to a settlement.

Related design: [Station Construction Options](../engineering/station_construction_options.md) (how stations are built), [ISRU Fabrication Chain](../technical/isru_fabrication_chain.md) (in-situ production), [Atmospheric Harvesting](atmospheric_harvesting.md)

---

## Verified against code (commit `c5f0d9e`, 2026-10-29)

| Topic | What the code does |
|-------|--------------------|
| Settlement types | `settlement_type` enum: `base`, `outpost`, `settlement`, `city`, `station`. |
| How the type is set | On every change to `current_population` the type is reassigned from population: **0–9 → base, 10–99 → outpost, 100–999 → settlement, 1000+ → city**. A `population_requirements` method defines the same minimums (base ≥ 1, outpost ≥ 10, settlement ≥ 100, city ≥ 1000) but is not registered as a validation in the settlement model files. This rule never assigns `station`. |
| What a settlement has | Owner (optional), colony (optional), accounts, inventory, missions, marketplace, location, docked crafts, base units, orbital construction projects, jobs, construction jobs, and `structures` (all `Structures::BaseStructure`, linked by `settlement_id`). |
| Orbital settlement | `Settlement::OrbitalSettlement` exists and is active. It shares the settlements table; its location comes from its first structure, and its population capacity and storage are summed over its structures. |
| `SpaceStation`, `OrbitalDepot` | Both `Settlement::` classes are marked **RETIRED 2026-04-10** in code ("kept for git history only. Do not use this class."). Replacement: `Settlement::OrbitalSettlement` with `Structures::OrbitalStructure`. Stations and depots still exist in the game as structures: the construction service reads space station blueprints from a `structures/space_stations` data path, and the AI foothold planner has an `orbital_depot` pattern. A structure's `settlement` link is optional in the model, so a structure can exist without belonging to a settlement. |
| Structure types | Under `Structures::BaseStructure`: `CraterDome`, `HabitationFacility`, `Hangar`, `ManufacturingFacility`, `OrbitalStructure`, `PowerStation`, `SolarArray`, `StorageFacility`, `Worldhouse` (`ConvertedBase` extends `Worldhouse`). There is no `Structures::SpaceStation` or `Structures::OrbitalDepot`. |

**Dome architecture — source-verified (2026-12-19):** A dome is a structure, not a settlement or separate table. The current implementation is `Structures::CraterDome < Structures::BaseStructure`; dome dimensions, status, layer type, completion estimates, and notes are stored through `operational_data` accessors. A settlement may contain a CraterDome alongside other structures, and the dome may contain nested structures through `container_structure_id`. The old `Settlement::Dome` model is absent. Do not create a separate Dome settlement/table or infer that every dome is itself a self-sustaining Biosphere; the controlled atmosphere is an engineered enclosure with ongoing support requirements.

**Settlement inheritance and shared core — source-verified (2026-12-19):** `Settlement::OrbitalSettlement` inherits directly from `ApplicationRecord`, uses the `base_settlements` table, and includes `Settlement::SettlementCore` plus `SettlementFees`; it does **not** inherit from `Settlement::BaseSettlement`. `BaseSettlement` independently inherits from `ApplicationRecord` and includes the same shared core plus surface-specific concerns and callbacks (including LifeSupport, EnergyManagement, surface location, population-tier adjustment, and per-person life-support defaults). `SettlementCore` holds genuinely shared ownership, colony, account, structures, missions, and common settlement behavior. This is the final separation; the earlier `OrbitalSettlement < BaseSettlement` stub in the March 31/April 1 task sequence was an intermediate state and is not the current architecture.

**Orbital-type predicate — source-verified (2026-12-19):** Both settlement classes include `SettlementCore`, which defines `orbital?` as `is_a?(Settlement::OrbitalSettlement)`. `Logistics::InventoryManager` uses this predicate to distinguish orbital from surface settlement inventory. An earlier audit checked only the concrete model files and incorrectly concluded the method was absent; the shared concern provides it. The April 2026 task proposing a BaseSettlement-only method is superseded by this shared implementation.

**Settlement accounts and ownership defaults — source-verified (2026-12-19):** `SettlementCore` currently exposes both a legacy `has_one :account` association and `has_many :accounts` for multi-currency accounting, plus `gcc_account` to find/create the GCC account. Use the currency-specific helper when a GCC balance is intended; do not assume the generic `account` association is an unambiguous account in a multi-currency system. The current `SettlementCore` owner association is polymorphic and `optional: true`; the model does not enforce universal ownership. The `base_settlement` test factory defaults to a Player owner (with an explicit `owner_type: :development_corporation` option), and its `:independent` trait only clears `colony_id` while retaining the owner. A March 14 task proposed changing the factory default to a Development Corporation, but that is not the current factory behavior and is not a game-level rule about every settlement's owner. Real mission/seed ownership must be read from the actual data.

**StructureCore proposal status — source-verified (2026-12-19):** The April 18 `StructureCore` item in `completed/` is a design-only task with no completed decision or implementation report. No `StructureCore` concern exists in the current source tree. `BaseStructure` declares its `Settlement::BaseSettlement` association, while `OrbitalStructure` overrides it with `Settlement::OrbitalSettlement`; the current code uses per-class associations, not a polymorphic `settlement_type` on structures. Do not assume the proposed shared concern was implemented.

**Population capacity is unit-derived — source-verified (2026-12-19):** `Craft::BaseCraft#population_capacity` and `Structures::BaseStructure#population_capacity` sum capacity from installed `base_units`' `operational_data['capacity']` (supporting `passenger_capacity`, `capacity`, or a scalar value). `available_capacity` and `has_capacity_for?` derive from that sum and current population. Missing/empty capacity contributes zero; there is no hardcoded 100-person fallback. The old `Housing` concern has been removed rather than allowed to supply a misleading default. `Structures::OrbitalStructure#habitat_capacity` also reads installed-unit capacity, and `OrbitalSettlement#population_capacity` aggregates across its structures. A structure's blueprint/operational data therefore determines its actual habitat capacity; the settlement does not create capacity independently.


**Orbital structure concern composition — source-verified (2026-12-19):** The current `Structures::OrbitalStructure` includes `Structures::Shell`, `HasUnits`, `EnergyManagement`, `AtmosphericProcessing`, `Docking`, and `SpinGravity`. Its `settlement` association targets `Settlement::OrbitalSettlement` and is optional. The current class does **not** include the historical task's proposed `LifeSupport` concern; do not describe that concern as integrated merely because life-support-capable units or an artificial Atmosphere may be present. The actual life-support behavior must be traced through the installed units and Atmosphere paths.

**SpinGravity implementation boundary — source-verified (2026-12-19):** `SpinGravity` stores `rotation_rpm` and contains a centripetal-acceleration calculation plus `spin_for_gravity(target_g: 0.95)`. However, its methods call `location` and `diameter_m`. The inspected `OrbitalStructure` exposes `celestial_location` but does not define either of those methods, and `BaseStructure` defines neither. `Structures::ConvertedBase` also does not include `SpinGravity` in the current source. Therefore concern inclusion is not proof of a working artificial-gravity feature: the location/diameter interface and model coverage remain unresolved, and no operational artificial-gravity capability should be assumed until those gaps are addressed and tested.

### Orbital shipyard service handoff — source-verified (2026-12-19)

`Construction::OrbitalShipyardService` is structure-facing: it is initialized with an `OrbitalStructure`, resolves `structure.settlement` for the `OrbitalConstructionProject.station` association, queries projects through that owning OrbitalSettlement, and docks a completed craft at the shipyard structure (or falls back to the settlement's first structure when no explicit structure is supplied). Keep the physical worksite and owning settlement distinct: the structure performs the shipyard role; the settlement owns the construction project.

The same service file also contains a separate top-level `OrbitalShipyardService.create_shipyard_project` stub before the namespaced implementation. It logs that its implementation intent is unknown and creates a minimal project only when the argument responds to `settlement`. This is not the same as the namespaced instance service and should not be treated as the authoritative shipyard workflow. The April 18 task remains marked ACTIVE despite being stored in `completed/`; current source behavior, including this duplicate stub, takes precedence over its folder placement.

---

---

## ESTABLISHED INTENT — NPC footholds and player businesses without private settlements (2026-11-02)

**Intent:** Players may establish and operate businesses (harvesting, manufacturing, trading, logistics) at existing NPC foothold locations — such as Development Corporation bases or AI Manager-established depots — without first constructing their own private settlement infrastructure. A player could remain at an NPC foothold indefinitely, running a business that supports other settlements.

**Design implications:**
- Reduces early-game friction: players don't need to bootstrap full settlement infrastructure before participating economically.
- Creates natural entry points for new or casual players who want to contribute without the commitment of building a colony.
- NPC footholds become economic hubs where player businesses can coexist with AI Manager operations.
- Players remain at an NPC foothold indefinitely — no requirement to expand or build private infrastructure.

**Undecided implementation details:**
- Which NPC foothold types are eligible? (All Development Corporation bases? Only operational depots?)
- Does the player "lease" space, pay a fee, or operate freely?
- Can multiple players operate businesses at the same foothold, or is it exclusive?
- What happens if the AI Manager abandons or relocates the foothold?

> **Cross-reference:** See also [Player Independence: Staying Put Is Valid Play](../player/getting_started.md#established-intent--player-independence-staying-put-is-valid-play) in the getting-started page for the broader principle that staying at one location is valid play.

---

## Direction under discussion (owner, 2026-10-29) — DRAFT, not final

This is the owner's working direction for what makes a settlement a base, outpost, settlement, or city. **None of it is implemented**; the code (see above) still decides the tier by population alone. Items are marked **DIRECTION** (the owner's stated thinking) or **OPEN** (not decided).

### Why population alone is not enough (real-world reasoning)

These examples come from the owner's own region. They show how the ideas work in one place; other places define the same words differently.

- A community of roughly 700 to 1,000 people (a census count and a later survey estimate of the same place differ) with one elementary school, a few churches, one post office, a couple of clubs, and a volunteer fire department is a small community, not a city.
- An unincorporated community of about 5,700 people, with its own fire department, school, and churches, is still not a town. It is taxed by its county only, not by a city, and its mail goes to the nearby city.
- A city of about 30,000 has several providers of the same service (two hospitals, two malls), a wide variety of services (specialist care, shopping, entertainment, a university), and the services that smaller places around it depend on. It grew partly by absorbing smaller areas nearby.
- A fort or trading post can grow into a small town as people settle around it and services arrive. Many towns and cities began this way.
- What counts as a town or a city differs by jurisdiction; headcount does not settle it.

Under the current code rule, the first community would be a *settlement* by the census count (about 700) but a *city* by the survey estimate (about 1,066), because the two figures fall on either side of the 1,000 cutoff. The second (about 5,700) would be a city. Two official counts of one place give different tiers, which shows how fragile a population-only rule is.

### DIRECTION — three separate ideas

| Idea | Meaning |
|------|---------|
| **Development** | How developed a settlement is, driven by its services: *breadth* (how many kinds), *depth* (how many providers of each, so choice and backup), and *specialization* (services only a few places have). Size supports it but does not define it. |
| **Governance** | Who governs and taxes the settlement. It is independent of development: a settlement can be well developed yet not self-governing, or small yet self-governing. |
| **Sphere of influence** | Which hub a settlement is tied to for supply, trade, schools, health care, and mail, whoever governs it. Smaller settlements rely on services in a larger one nearby. |

Interdependence applies at every tier: almost no place is self-sufficient. Each makes some things and trades for the rest, and a city in particular relies on the region around it while serving that region. A tier therefore says what a place makes and provides, not how little it needs from others.

### DIRECTION — draft tier picture (for correction)

| Tier | Real-world anchor | What defines it |
|------|-------------------|-----------------|
| Base | Precursor site or remote research station | Built for a purpose; often automated with few or no residents. If crewed, it must produce oxygen. |
| Outpost | Small remote presence | Narrow purpose, small crew, relies on supply from elsewhere. |
| Settlement | Small community of several hundred to about 1,000 | People live there permanently; produces oxygen; everyday services; shares regional services with neighbors in its colony. |
| City | Regional hub | Many services with competing providers, specialized services, and it serves the settlements around it; depends on its surrounding region for materials. |

### DIRECTION — life support and crewing

- **A Settlement with human residents must be able to produce oxygen.** It is the first basic life support: a place where people cannot breathe cannot be settled. By body: on Luna, oxygen from regolith; on Mars and Venus, oxygen from processing CO₂.
- **Automated, uncrewed Settlements need no life support.** A Settlement can have zero residents.
- **Initial Luna sizing uses an ISS-sized six-person crew as its reference baseline.** This grounds the initial life-support and infrastructure requirements in real operational experience; it is a sizing reference, not a permanent population cap or a requirement to copy ISS hardware. See [Life-Support Systems & Waste Recycling](./life_support_systems_and_waste_recycling.md#established-intent--initial-luna-settlement-sizing-and-resource-recovery-2026-12-08) for the detailed intent, including the greenhouse, generator options, and shared gas-recovery pipeline.
- Beyond the initial Luna reference configuration, requirements for other settlement tiers and populations scale with their actual crew, resource balances, and infrastructure needs.
- **Luna's local supply and reserve strategy:** Local extraction, production, recycling, and recovery are primary. Earth is the only external backup when those systems cannot meet demand; Earth resupply lead times make growing reserves essential. Reserves and supporting infrastructure must expand with population and activity. Growth toward a city requires more than life-support capacity: power, food production, storage, maintenance, and civic services such as housing, schools, and hospitals must develop with the settlement. See [Life-Support Systems & Waste Recycling](./life_support_systems_and_waste_recycling.md#local-supply-recovery-reserves-and-earth-as-the-sole-backup).

### DIRECTION — lifecycle

Precursor missions prepare a place for human settlement. Robots go first; people come after. The Luna precursor sequence in [Precursor Mission Deployment](../technical/precursor_mission_deployment.md) is the reference pattern. As technology improves the steps may change, but the intent stays the same. An automated Settlement is therefore often an early **phase** of the same Settlement, which becomes crewed once it can support people. A location that is **not human-rated** can stay robotic permanently; being automated is not always a stage on the way to being crewed.

### DIRECTION — growth

A larger settlement can grow by **absorbing** smaller settlements nearby, bringing them under its jurisdiction and services. The more a settlement depends on a hub, the more natural the absorption.

### Relationship to the code

The code already groups settlements into a `Colony` (at least two settlements; it totals their population and resource needs). It has no notion of governance status, sphere of influence, or one settlement absorbing another. All of those would be new.

---

## OPEN — needs owner confirmation

No source for these was found in the documentation or the code. They are not part of the design until confirmed.

| Item | Note |
|------|------|
| Game services behind the tiers | Which services count (e.g., supply link, storage, production, market, shipyard, research, medical, emergency response, governance) and what each tier needs. |
| Services per settlement or per colony | Does a settlement count services it has itself, or those available through its colony or hub? |
| Governance statuses | Which statuses exist (sponsor-run, dependent, self-governing, chartered) and what each changes (taxes, fees, jurisdiction, contracts). |
| Absorption rule | Automatic past a threshold, a player or AI decision (contract or takeover), or both. What happens to the absorbed settlement's identity and structures. |
| Base and outpost: stage or kind | Are base and outpost early stages on the path to settlement and city, or purpose-built installations that are a different kind of place from a community? Real-world forts have grown into towns, so a base or outpost *can* become a community when people settle and services arrive; not all do (see also *human-rated*). Owner to confirm. |
| Permanence | Should temporary versus permanent residency be its own attribute alongside development, governance, and sphere of influence? |
| Where oxygen fits in the precursor sequence | The precursor page stops at the solar farm and never mentions oxygen or when people may arrive. What must be true before humans are allowed in? |
| Oxygen from imports at the start | The Super-Mars scenario imports oxygen from Earth until local extraction is online. Is an import-only start allowed temporarily, or is local oxygen production required first? |
| Precursor sequence: all worlds or Luna pattern | The precursor page calls the sequence "world-invariant". The owner's direction is that it is the Luna reference pattern and only the intent is constant. The page may need rewording. |
| What makes a location human-rated | Which conditions (environment, radiation, temperature, pressure, available oxygen source) decide it, and whether it is a property of the body, the specific location, or the facility. The code has `habitable?` for atmospheres and says gas and ice giants are "not habitable", but nothing marks a site as human-rated. |
| Sphere of influence | Is it the existing colony, the marketplace, or a new relationship? |
| Life-support requirements for other settlement tiers and populations | The initial Luna reference configuration is established as an ISS-sized six-person baseline. How requirements scale for other populations, tiers, and worlds remains to be defined from their actual crew, resource balances, and infrastructure. Code only validates per-person food, water, and energy rates; `Settlement::LifeSupport` is a stub that always reports `operational`. |
| Structure-count ranges per tier | Values such as 1–2 / 3–5 / 6–10+ structures were proposed in an earlier draft of this page with no source. The code tiers by **population**, not structure count. |
| Stage-gate rule ("each tier needs the prior life-support loop online") | No source found; nothing in the code enforces it. |
| Per-tier descriptions | Earlier wording ("minimal life support", "integrated ISRU loops", etc.) has no source. |
| Per-tier construction costs and durations | Not defined anywhere found. |
| Role of the `station` type | Population-based reassignment never produces `station` and would overwrite it on the next population change. Since a space station is now a structure (see Orbital Settlements), is the `station` value still needed in `settlement_type`, or is it left over from before the change? |
| What makes a standalone structure part of a settlement? | A depot such as the Earth LEO depot is a structure that is not a settlement. Does one ever join a settlement, for example by being absorbed, or does it stay on its own? |
| Settlement market scope and orbital logistics | **Resolved owner direction (2026-12-29):** each settlement has one shared market, including orbital settlements with physically disconnected structures. Goods are not tracked in separate per-structure market inventories; physical movement is abstracted through local logistics and inter-structure transport. See [Settlement-wide markets and physical logistics](../logistics/player_inventory_and_settlement_storage.md#settlement-wide-markets-and-physical-logistics--owner-confirmed-intent-2026-12-29). Item-location metadata may be useful, but its canonical key and operational semantics are not yet verified. |
