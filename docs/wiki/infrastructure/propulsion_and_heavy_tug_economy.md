# Propulsion Classes & Heavy-Tug Economy

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-12  
> *Audit Summary:* Design intent specification. Code implementation pending or unverified as of audit baseline.
> *Owner clarification updated:* 2026-12-04. Conventional tugs move suitable smaller asteroids within a still-undefined size limit and cannot move Phobos or Deimos. Atlas is the much larger Moon Mover, intended to move bodies beyond tug capability, with Phobos and Deimos as intended applications. Atlas remains under design; target-installed propulsion is an exploratory concept, not a finalized architecture. Code implementation remains pending or unverified as of the audit baseline.

This page consolidates all still-valid material about propulsion classes (HLT tiers, tug technology progression) and the heavy-tug economy that operates across the pre-player pipeline, station construction pipeline, Sol system reference, and related pages. It covers what is stated in live wiki sources; gaps are marked **OPEN**. The cross-craft energy and fuel architecture is documented in [Fusion Power and Fuel Strategy](fusion_power_and_fuel_strategy.md).

## Current Ship-Class Set (DIRECTION)

The current general-purpose spacecraft families defined for the early design baseline are **HLT, Cycler, and Tug**. This is the current established set, not an exhaustive limit on future spacecraft families.

| Ship class | Design heritage and operating environment | Current role / construction direction |
|---|---|---|
| **HLT (Heavy Lift Transport)** | Surface-capable transport design originating in Earth cargo-lift requirements. Its design retains atmospheric entry and landing capability, including in later Mk versions. | Earth-to-orbit cargo lift and surface logistics, with adaptations for other transport and mission roles. The design is also useful for Mars surface operations. It may be manufactured away from Earth without changing its underlying design heritage. |
| **Cycler** | Space-only craft; does not need atmospheric entry or landing capability. | Long-range/interplanetary transportation on established routes. It can temporarily provide carrier services by transporting equipment and smaller craft. Initial cyclers are constructed in orbit at the Earth–Moon L1 shipyard. |
| **Tug** | Space-only craft; designed for orbital work rather than surface landing. | Heavy-duty orbital construction, body capture, station-keeping, and relocation of suitable smaller objects within the Tug's capability; large-body movement beyond tug capability is the intended role of Atlas, which remains under design. Initial tugs are constructed in orbit at the Earth–Moon L1 shipyard. |

**Design heritage is not the same as manufacturing location.** An HLT built at an orbital or planetary shipyard remains an HLT whose architecture retains atmospheric-entry and landing requirements. Conversely, space-built craft that never land can omit those systems and devote their mass, volume, structure, and equipment to space operations. The tug and cycler are examples of this space-only design approach.

The HLT Mk1 is the early chassis used for precursor and Luna logistics, and its original recommended Venus and Titan harvesting fits remain valid for shorter local harvesting loops. A Mk1 Venus fit can harvest and deliver to a Venus depot; a Mk1 Titan fit can harvest and deliver to a Saturn-system depot. The Mk1 limitation is the longer hull trip needed to deliver harvested resources directly to Luna: cumulative cryogenic propellant boiloff makes those extended missions impractical with the original arrangement. HLT Mk2 and Mk3 are distinct later chassis developed to make the expanded Luna-support missions practical. They retain the HLT's surface-entry and landing heritage; they are not merely destination settings or interchangeable Mk1 fits.

Future space-only families are planned but not yet fully designed. These include dedicated **carriers** and different specialized **harvesters** intended for space construction and operation. They can be substantially larger than surface-capable HLTs because they do not have to accommodate Earth/Mars atmospheric entry and landing. A cycler may temporarily fulfill a carrier role until a dedicated carrier is designed and available; carrier is therefore a capability/operational role, not a permanent reclassification of the cycler.

The expanded Luna-support harvesting programs target HLT Mk2 for Venus and HLT Mk3 for Titan. This does not invalidate the original Mk1 local-depot harvesting fits. Nor does it establish that all future harvesting craft must be HLTs or preclude dedicated space-built harvesting families. The distinction between chassis capability, operational recommended fit, route, and a future purpose-built space-only harvester must be maintained.

The initial Cycler and Tug construction location is a deliberate infrastructure dependency: both are built in orbit at L1, rather than being early Earth-built ships. This assumes the L1 shipyard and its supporting industrial/logistics capacity have first been established. Exact production rates, fleet counts, and detailed build recipes remain OPEN.

### Technology-tree implications: early settlement fleet versus later spacecraft industry

The HLT, Cycler, and Tug are the **initial spacecraft families for early settlement and infrastructure development**, not the complete intended spacecraft roster and not an end-state technology ceiling. Their early availability supports the first settlement options and the industrial/logistics capabilities needed to expand beyond them.

Technology progression must represent both:

1. **Advancement within established families** — successive HLT Mk designs that retain the HLT's atmospheric-entry and landing requirements; and later improvements/capabilities within Tug and Cycler families.
2. **Emergence of additional spacecraft families** — research and manufacturing capabilities that enable purpose-built space-only craft, including dedicated carriers and specialized harvesting craft, along with other future designs as they are established.

The technology tree must not imply that all later spacecraft are merely Mk upgrades of HLT, Tug, or Cycler, or that these three families exhaust the design space. New families represent new engineering architectures and operational capabilities, not simply higher Mk numbers.

Unlocks should reflect the capabilities and industrial prerequisites needed to design, construct, and operate each family. In particular, advanced orbital/space manufacturing enables large craft that do not need atmospheric entry or landing systems; these craft can be substantially larger and optimized for space operations. The location where a vehicle is manufactured does not, by itself, determine its design family: an HLT manufactured in space remains a surface-capable HLT.

**OPEN — exact technology mapping:** The research nodes, technology levels, manufacturing-facility requirements, prerequisites, and unlock order for dedicated carriers, specialized harvesters, and other future spacecraft have not been specified. Do not assign them to particular Technology Levels or research nodes until the technology tree is reviewed and those dependencies are designed. The existing distinction between settlement-wide Technology Level and per-blueprint Mk generation must be preserved; a new spacecraft family is not synonymous with a new Mk generation.


---

## Atlas Moon Mover — DESIGN EXPLORATION (2026-12-04)

An earlier Atlas concept treated it as a seed/construction craft that establishes propulsion engines integrated directly into the target moon, with the moon functioning as the long-duration propulsion platform. This remains an exploratory engineering approach only. The owner-confirmed defining intent is that Atlas is a much larger Moon Mover intended to move bodies beyond conventional tug capability, with Phobos and Deimos as intended applications. Atlas remains under design; its architecture and performance are not finalized.

Target-integrated propulsion is one candidate approach retained from earlier design work. It is not selected over a propulsion system carried by Atlas or another architecture. Atlas's defining intent is the much larger vehicle's ability to move bodies beyond tug capability; its propulsion, target interface, and operating method remain open.

Reference masses:
- **Phobos:** 1.0659 × 10¹⁶ kg
- **Deimos:** 1.4762 × 10¹⁵ kg

Objects around 10¹⁰ kg are small asteroids (roughly 200 m across), not Phobos-sized. The 10¹⁰ kg class must not be used as a substitute for either moon's mass.

The surviving Tug documents contain historical mission claims and numerical examples that are inconsistent with the actual moon masses and the Tug's demonstrated design scale. Treat those claims as legacy errors, not validated Tug capabilities. Atlas itself requires substantial craft redesign, and its integrated propulsion network requires a separate engineering design.

**OPEN:** engine type and count; embedded/integrated geometry; power source and distribution; reaction mass and feed; thermal rejection; thrust vectoring; structural loads; fabrication and installation logistics; commissioning; target orbital change; burn duration; and total mission economics. No specific thrust, power, or engine count is established here.

---

## 1. Propulsion Classes

### 1.1 Heavy Lift Transport (HLT) Tiers

The **HLT Mk1 is the only HLT design established for the initial fleet**. Newer HLT marks are planned, including improvements relevant to extended-range and specialized logistics work, but their designs and specifications are not yet established.

| Initial design | Primary Build Site | Established Role / Capability | Thermal & Cryogenic Boundary |
|-----------------|-------------------|-------------------------------|------------------------------|
| **HLT Mk1** | Earth-produced | Operational transport craft used during the Luna buildup precursor missions. It supports early Luna logistics; it is not the Venus or Titan harvesting rework. | Passive thermal protection; its cryogenic storage/boiloff performance is inadequate for the multi-year Titan harvesting mission. |

> **Cross-link:** For the pre-player pipeline and L1 shipyard construction context, see **[Pre-Player Era Logistics Pipeline](./pre_player_era_logistics_pipeline.md)**. Note: the initial Luna test profile prefers Earth-import CH₄/N₂; the Venus–Luna Sabatier loop is a later/alternate path, not a gate on early HLT ops.
> **Cross-link:** For cycler network integration (Tier 3 transport), see **[Import Order & Cycler Models](../logistics/import_order_and_cycler_models.md)**.


### Venus and Titan harvesting design material: mark assignment and source status (DIRECTION)

The target chassis for the expanded Luna-support harvesting missions are HLT Mk2 for Venus and HLT Mk3 for Titan. HLT Mk1 remains the early operational transport vehicle and also retains its original local Venus- and Titan-depot harvesting fits; it is not capable of the longer hull trips made impractical by cumulative propellant boiloff. The experimental HLT Prototype is a separate earlier demonstration vehicle and is not Mk1.

Existing uploaded craft operational data, mission profiles, and manifests contain Venus and Titan harvesting configurations, processing fits, storage assumptions, and repeatable mission-cycle material. Preserve these as legacy design inputs for review, but do not treat their existence or older phase labels as proof that HLT Mk1 performs Venus harvesting or that the final Mk2/Mk3 specifications are settled. Reconcile every payload, unit fit, tank count, processing chain, cargo composition, and mission profile against the current Mk2 Venus and Mk3 Titan roles before promoting it into implementation requirements.

The retained Venus design material includes CO₂ processing/splitting, possible gas separation, O₂/LOX support, and collection of N₂ and other atmospheric constituents. The retained Titan material includes methane and nitrogen recovery, gas separation, cryogenic storage, and the separate oxidizer requirement. These are candidate equipment and process requirements, not a finalized mark-specific bill of materials. HLT Mk2 must preserve delivered Venus CO₂ for Luna's Sabatier methane production; onboard processing must not be described as producing lunar methane. HLT Mk3's intended resource exports are nitrogen and hydrocarbons for the wider industrial network.

The historical mission files describe outbound/return cycles, Luna turnaround, depot use, and local delivery legs. Those routes must be re-evaluated against the corrected timing: HLT Mk2/Venus harvesting arrives after Luna habitation and the start of PSR mining, while Luna buildup continues, and should be available before or during L1 Depot construction to enable full-scale lunar methane production and local HLT refuelling. HLT Mk2 must not be gated on completion of both depots. HLT Mk3/Titan harvesting is a later program that benefits from the depots and lunar methane ramp-up; its exact deployment window remains open.

The historical files also contain unresolved discrepancies in tank counts, separator counts, Mk2/Mk3 cryogenic tank identifiers, fuel loads, payload estimates, and transit assumptions. Preserve these as source-reconciliation questions rather than selecting values silently. No specific quantities or performance figures are validated by this section.

**HLT Mk1 role clarification — OWNER-CONFIRMED (2026-12-08):** HLT Mk1 is the early operational vehicle used during Luna buildup precursor missions. Its original Venus and Titan recommended fits remain supported for local harvesting loops to the Venus and Saturn depots respectively. Do not confuse those local missions with the later, longer hull trips required to deliver resources directly to Luna; cumulative cryogenic propellant boiloff made those extended Mk1 missions impractical. Mk2 and Mk3 are separate new chassis developed to enable the expanded Venus and Titan Luna-support missions.

As industrial infrastructure expands, larger craft can be built and serviced at shipyards that have the necessary capability. L1 is the first planned deep-space shipyard; later capable shipyards at Mars and Venus can independently construct and service larger spacecraft. The exact unlock criteria, shipyard capability levels, and specifications for later HLT marks remain OPEN.

Long-haul gas transport should use a purpose-built, specialized gas tanker rather than relying on the HLT Mk1. The tanker loads gases at a depot, rendezvous and docks with an interplanetary cycler for the long transit, then undocks during the destination approach and completes the local delivery leg to the receiving depot. The exact relationship between this specialized tanker design and future HLT marks (a tanker variant versus a separate space-only craft family) remains OPEN. The tanker and cycler are separate assets with coordinated but distinct missions; docking, shared transit, undocking, and final delivery are explicit navigation events.

**Visual-role distinction — OWNER CLARIFICATION (2026-07-15):** An atmospheric skimmer and a gas tanker require distinct visual representations because they perform different jobs. The skimmer carries the equipment needed to enter and collect atmospheric material. The tanker is a depot-loaded transport craft: show gas-storage and transfer/docking capability, but do **not** add atmospheric scoops or intake hardware. Preserve the distinction in generated imagery even while the tanker’s final relationship to the HLT family (variant versus separate space-only craft) remains OPEN. Each role should have its own object-specific visual identity; do not merge them into multiple views of one interchangeable craft.

The historical Titan design constraint remains relevant but must be stated accurately: the initial HLT Mk1 cryogenic arrangement was considered inadequate for the extended hull trip needed to support Luna because of cumulative boiloff. This did not prevent a Mk1 Titan harvesting loop that returns to a nearby Saturn-system depot. The same distinction applies to a Mk1 Venus fit returning to a Venus depot. The limitation explains why separate Mk2 and Mk3 chassis were pursued for the longer Luna-support logistics; it does **not** mean the original Mk1 local harvesting fits or repeatable mission profiles were never designed. The supplied Titan craft data identifies a Titan harvesting program research requirement and a boiloff-enforcement gate at Phase 12 and later. Its note refers to Mk3 cryogenic storage/cooling at 0.07% daily loss, while its recommended fit names Mk2 multipurpose cryogenic tanks. This internal tier discrepancy must remain OPEN pending reconciliation; do not convert it into a claim that the craft configuration itself is undefined.

PSR ice mining begins with the first human mission. Water processing and electrolysis provide H₂/O₂; as liquefaction, cryogenic storage, transfer, and supporting infrastructure become available, this production supports hydrolox for Luna-built transport working with mass-driver infrastructure to deliver lunar materials toward L1. Initial N₂ and CH₄ remain Earth imports. Later HLT Mk2 Venus harvesting supplies CO₂ and some supplemental N₂ for local Sabatier methane production using PSR-derived H₂. HLT Mk3 later supplies Titan hydrocarbons and N₂. Production rates, storage losses, throughput, and economics require simulation and validation.

**Source reconciliation / OPEN:** the uploaded craft data lists four multipurpose cryogenic tanks for each configuration, while both mission summaries describe five MP-CSTs and approximately 50,000 kg of additional fuel/LOX storage. The Venus phase file deploys three gas separators plus two CO₂ splitters, while the Venus recommended fit lists the two CO₂ splitters but not the three gas separators. The Titan craft data's Mk2 tank identifier conflicts with its Mk3 cooling/boiloff note. Mission-profile files also reference legacy manifest/task-list filenames that do not exactly match all uploaded versioned files. Preserve these differences for source reconciliation rather than silently selecting one value. Other quantities in the summaries (fuel loads, payload estimates, transit assumptions) are design inputs, not automatically validated game constants.

The currently documented Titan and Venus harvesting craft are HLT configurations with defined mission profiles. This reflects the established early mission designs; it does not make HLT the universal architecture for atmospheric or resource harvesting. Future space-only harvesting craft are a planned separate family, with their own size and design assumptions. Their detailed classes, configurations, and specifications remain OPEN.

### Exploratory HLT mark progression for target-specific harvesting (PROPOSAL — 2026-11-28)

The owner is exploring a target-oriented evolution of the HLT family rather than assuming the initial Mk1 configuration is suitable for every harvesting destination. The current path to investigate is:

- **HLT Mk1 — Luna / precursor operations:** operational transport vehicle for the Luna buildup precursor missions. It is not the Venus harvesting rework.

- **HLT Mk2 — Venus harvesting:** explore adapting the HLT for the Venus environment and atmospheric-harvesting mission, including the equipment, storage, thermal management, endurance, and processing needed to recover useful atmospheric resources and produce some of the propellant required by the craft.
- **HLT Mk3 — Titan harvesting:** explore a further target-specific adaptation for Titan, including the extended mission duration, cryogenic storage and boiloff management, atmospheric processing, and recovery of local methane to supply part of the craft's fuel demand. Titan does not provide atmospheric oxygen, so the required oxidizer remains a separate supply/production problem.

The harvesting concept is that each target-adapted craft should be able to use resources available at its destination to produce or replenish **part** of its own propellant where practical. This is not a claim of complete fuel independence: the usable products, conversion equipment, energy requirements, oxidizer supply, storage losses, return reserves, and imported propellant balance must be evaluated separately for Venus and Titan. For example, Venusian CO₂ processing can provide oxygen/LOX, but a complete methane loop requires a hydrogen source; Titan provides methane but not the oxygen oxidizer.

This is an **exploration and design path**, not a finalized Mk specification or a commitment that all HLTs must use the same propulsion or processing fit. The **Mk designation identifies the platform class / technology generation; the fit identifies its intended use**. A fit selects the harvesting equipment, processing systems, tank and cargo arrangements, propulsion/refueling provisions, and mission-specific equipment. Each mark should be capable of performing its intended role efficiently while retaining the ability to be reconfigured for compatible secondary roles. A Mk3 configured for Venus harvesting is not invalid merely because Titan is its intended specialization; compare the resulting capability and delivered economics rather than treating destination as an exclusive class restriction. The Mk2 and Mk3 equipment fits, propulsion changes, tank arrangements, processing capacity, mission profiles, and degree of local propellant production remain open for design and validation. Existing craft data and mission profiles are design inputs to reconcile during that work, not proof that the proposed mark progression is implemented or fully validated.

### HLT Mk2 Venus timing and later depot-supported refueling (DIRECTION — 2026-12-04)

The Titan harvesting program is a later deployment that benefits from the orbital depot network being operational and stocked. HLT Mk2 Venus harvesting is different: it arrives sometime after habitation and the start of PSR mining, while Luna buildup continues. The Mk2 launch timing remains OPEN — it is not gated on L1 Depot construction or its completion. Full-scale lunar methane production requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂. Depot fuel supply during construction logistics can use hydrolox-assisted transport: Luna-based transports planned on hydrolox while available, an availability choice that reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2. The depot network supports later refuelling and logistics; its complete construction is not a prerequisite for beginning Venus harvesting.

The HLT Mk2 Venus deployment occurs after Luna habitation and the start of PSR mining; its launch timing remains OPEN and is not tied to L1 Depot construction. Its initial mission cannot assume the completed L1/LEO depot network; its departure propellant, staging, and turnaround must be supported by the infrastructure actually available at that point. Once depot capacity exists, spare cargo capacity may be used to deliver additional Earth-exported methane or other supplies where economically useful. The exact early refuelling and cargo-transfer arrangement remains open. Depot fuel supply during construction logistics benefits from hydrolox-assisted transport: Luna-based transports planned on hydrolox while available, an availability choice that reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2.

The later HLT Mk3/Titan program benefits from an operational depot network and ramping lunar methane production. Earth-exported methane and other supplies can fill temporary deficits while local production and Titan deliveries scale. Once Luna can supply required methane inventory, Earth cargo capacity can be redirected to other deficits. The exact Titan oxidizer, depot-refuelling, and tanker/cycler arrangements remain to be reconciled with the Mk3 design.

The depot network must be built with storage and transfer capability appropriate to the traffic it supports. Do not make the completed depot network a prerequisite for the earlier HLT Mk2 Venus capability. HLT Mk2 enables the Venus CO₂ supply that supports full-scale lunar methane production and local HLT refuelling; the L1 and near-LEO depots reduce export and logistics costs as they come online. HLT Mk3/Titan harvesting is a later program that can use the established depot network. Titan's intended resource contribution is N₂ and hydrocarbons for Luna expansion, shipyards, and new ships. Earth remains the fallback source for resource deficits at a cost.

This is a proposed deployment and depot-utilization strategy, not a finalized tank fit, depot inventory specification, or validated launch-cost calculation. The amount of cargo capacity, tank isolation/plumbing, transfer sequence, and trade-off against payload, mission reserves, and vehicle performance remain to be engineered.

No blueprint, mission JSON, application code, or runtime behavior is changed by this wiki note.

### Docking-capable craft: attitude and proximity control (DIRECTION)

Craft designed to dock with stations, depots, cyclers, or other spacecraft are expected to carry a dedicated low-thrust control-propulsion capability. This system provides attitude control and fine translational authority for rendezvous, approach, alignment, station-keeping, and final docking. It is distinct from the main propulsion system used for major trajectory and orbital maneuvers.

This is an expected capability of docking-capable craft, not a claim that every existing blueprint already specifies its hardware. The current HLT Mk1 fit's exact control-thruster equipment, propellant, feed system, and performance remain to be verified against its blueprint and operational data.

Compressed stored gases may serve as reaction mass where the installed control thrusters are designed to use them. CO recovered as a byproduct of CO₂ processing is one possible operational propellant/resource, alongside its potential value as delivered industrial feedstock. The craft's policy can retain CO for proximity maneuvers, place it in mixed-volatiles cargo for downstream processing, reserve dedicated capacity, or vent it. Do not assume CO compatibility for a control-thruster system until the installed system's propellant requirements are defined.

> **OPEN:** Identify control-thruster equipment and propellant/feed specifications in each docking-capable craft blueprint; determine whether HLT Mk1 has this capability in its current fit or requires a later fit/upgrade. Establish thrust, impulse, storage-pressure, and propellant-consumption data before calculating docking reserves or CO savings.

### 1.2 Tug Propulsion Technology Progression

The asteroid relocation tug is a modular propulsion platform. The current design notes describe an intended technology progression:

| Progression | Propulsion design | Role / status |
|---|---|---|
| **Initial** | Nuclear Thermal Rocket (NTR) | Initial propulsion baseline; modular NTR engines provide a high-thrust maneuver option. |
| **Advanced** | Direct Fusion Drive | Later, more efficient propulsion option as the technology becomes available. |
| **Ultimate** | Continuous Fusion Drive | Advanced continuous-thrust option for later operations and expanded capability. |

The tug design also identifies **massive slag engines** for asteroid-relocation work. Its modular ports are intended to support more than one propulsion type and hybrid/mixed configurations as technology advances. Design notes identify compatible equipment options including nuclear and fusion reactors, Continuous Fusion Drive, VASIMR and ion engines, a ramjet collector, and xenon and methane tanks. This is a compatibility/options inventory, not evidence that all units are installed or operated simultaneously; exact unit identifiers and specific configurations still require blueprint verification.

Keep the engineering roles distinct: a reactor or other power source supplies energy; a propulsion device converts energy and expelled mass into thrust; xenon, methane, and processed slag are propellant/reaction-mass inventories where compatible. A fuel or reaction-mass tank is not itself an engine, and slag is not an energy source. Direct-fusion propulsion and a fusion reactor powering an electric thruster are also different configurations.

The progression does not establish exact Mk1/Mk2/Mk3 equipment fits or a one-to-one mapping between tug mark and propulsion technology. The initial Mk1 tug can relocate suitable smaller asteroids but cannot relocate Phobos or Deimos as whole moons. Later Mk2/Mk3 designs may expand that capability; no mass threshold or performance is established here.

> **OPEN:** Exact technology unlock conditions and research prerequisites for each propulsion option.  
> **OPEN:** Which compatible units are installed in each actual tug fit, and which combinations are supported simultaneously.  
> **OPEN:** Specific thrust, Isp, power, propellant-consumption, delta-v, and dry/wet-mass figures.

---

## 2. Heavy-Tug Role & Operations

### 2.1 Core Missions

Heavy tugs (specifically the **Asteroid Relocation Tug** class) are intended to be manufactured at L1 shipyards once that industrial capability is established. Their roles span:

| Mission | Description | Phase |
|---------|-------------|-------|
| **Smaller-asteroid relocation** | Capture and relocate suitable smaller asteroids within the tug's capability; the Mk1 can support this scale of relocation, including a possible belt-asteroid shell/foundation for Venus stations | Phase 3–4 |
| **Atlas large-body movement** | Atlas is the much larger Moon Mover intended to move bodies beyond tug capability, with Phobos and Deimos as intended applications; design and performance remain open | Long-term option; engineering OPEN |
| **Belt Capture** | Move into the Asteroid Belt to capture suitable raw asteroids within the tug's capability | Later option; size and target limits OPEN |
| **No-Moon Anchoring** | Reposition suitable smaller asteroids into orbit around moonless bodies (Venus, Eden, System B) as possible structural anchors for AWS/WS stations | Later option; capability and economics OPEN |
| **Post-Snap Recovery** | Transit through stabilized portals to Eden's legacy anchor site; haul EM-loaded legacy WS to exit coordinates | Post-Snap |

### 2.2 Slag Propulsion Economy

A defining feature of the heavy-tug economy:

- When a celestial body is converted via Rule B hollowing, **30%** becomes structural hull/decks/framing and **70%** becomes inert slag.
- The waste slag is processed into reaction mass propellant (`slag_fuel_id`) via onboard slag engines.
- The processed slag is reaction mass, not an energy source. The installed propulsion system and its power source are still required to produce thrust.
- On the tug, slag engines support the tug's own asteroid-relocation and orbital-positioning operations. This is distinct from mounting separate slag drives directly on Phobos or Deimos.

> **Cross-link:** For the full Rule B hollowing mechanics (mass ratios, structural disqualifiers), see **[Pre-Player Era Logistics Station Construction Pipeline](./pre_player_era_logistics_station_construction_pipeline.md)**.

### 2.3 Phobos/Deimos-mounted slag propulsion — separate orbital-engineering option

**DIRECTION — owner clarification, 2026-11-27**

Rather than relocating Phobos or Deimos with the Mk1 tug, one long-term option is to install slag drives directly on the moons. The drives would use waste slag as reaction mass and apply thrust gradually over extended periods to raise, reshape, or stabilize the moon's orbit as appropriate.

This is a separate installation and operating concept from the slag engines mounted on an asteroid relocation tug. It is not limited by the Mk1 tug's inability to tow or relocate a whole moon, and it is not merely a station-keeping-only claim. The direction and duration of thrust determine the resulting orbital change; no specific orbit, maneuver profile, thrust level, timeline, slag throughput, or achievable stabilization is established.

The drives still require an energy source and supporting installation/maintenance capability. The AI Manager may eventually compare this option with leaving a moon in its current orbit or using a more capable later-generation tug to relocate it. The existence of this option does not make it the mandatory strategy.

> **OPEN:** Power source and propulsion configuration; installation and maintenance logistics; slag processing, storage, and feed rates; thrust-vector control; orbital targets and maneuver validation.

### 2.4 Tug Operational States

| State | Power Draw | Fuel Consumption | Speed / Range |
|-------|-----------|-----------------|---------------|
| Docked | 150 kW idle; 2 h daily maintenance | — | — |
| Cruise | 1,000 kW | 50 kg/hour | Max 15 km/s |
| Capture Approach | 3,000 kW | 150 kg/hour | 0.5 km/s approach |
| Capture Active | 5,000 kW | 5,000 kg for 24 h | — |
| Towing | 2,500 kW | 100 kg/hour | 50 km/day tow speed |
| Release Positioning | 3,500 kW | 180 kg/hour | 48-hour duration |

> **OPEN:** Whether these operational states apply to all tug classes or only the Asteroid Relocation Tug specifically.  
> **OPEN:** Surface propulsion mode details (installs `asteroid_propulsion_module` units on surface for targets > 10¹⁰ kg) — needs integration into this page.

### 2.5 Dual-Operation Modes

The Asteroid Relocation Tug supports two distinct operational modes:

| Mode | Target Mass | Method |
|------|------------|--------|
| **Traditional Towing** | < 10¹⁰ kg | Direct physical attachment to asteroid hull; thrust via towing cables |
| **Surface Propulsion Installation** | > 10¹⁰ kg | No physical attachment; installs `asteroid_propulsion_module` units on surface |

---

## 3. Where Tugs Are Built / Staged

### 3.1 Build Location

- **L1 Earth-Moon Lagrange Shipyard** is the first planned deep-space vessel construction nexus and the initial build site for Heavy Tugs and Cyclers. It is an early industrial capability, not a permanent exclusive build location for every later spacecraft. As Mars and Venus develop capable shipyards, they can also construct and service larger spacecraft. Exact class-by-class manufacturing and servicing capability remains OPEN.
- L1 shipyards are constructed using Luna-sourced bulk raw materials (structural silicates, refined metals) and specialized/high-tech imports from Earth as needed, with the L1 and near-LEO depots supporting the logistics chain.

### 3.2 Staging & Deployment

| Step | Location | Action |
|------|----------|--------|
| **Build** | Earth L1 Shipyard | Capital craft fabrication (Heavy Tugs + Cyclers) |
| **Propellant fill** | L1 Fuel Depot | Methalox loading from Venus-Luna Sabatier loop |
| **Deploy to Mars** | Mars system | Tug operations begin; assess in-place moon work and direct-mounted orbital-engineering options separately from smaller-body relocation |
| **Deploy to Belt** | Main Belt | Phase 4: belt capture and no-moon anchoring |

> **Cross-link:** For L1 depot as the Venus-Titan-Luna logistics triangle hub, see **[Import Order & Cycler Models](../logistics/import_order_and_cycler_models.md)**.

---

## 4. Relationship to Cyclers, Mass Drivers & Pre-Player Phases

### 4.1 Tug ↔ Cycler Relationship

| Aspect | Heavy Tugs | Cyclers |
|--------|-----------|---------|
| **Role** | Build infrastructure, capture/relocate suitable smaller bodies, shuttle cargo | Reusable vehicles operating recurring interplanetary transport routes; may provide temporary staging but are not permanent stations |
| **Timeline** | Phase 2 (build) → Phase 3 (deploy) → Phase 4 (belt ops) | Phase 3+ (regular routes operational) |
| **Ownership** | AstroLift (NPC fleet); eventually player-owned | AstroLift (owned and operated all cyclers) |
| **Interaction** | Skimmer craft match vectors with cyclers for orbital insertion/extraction at terminal hubs | Tugs act as shuttle craft to cycler meetup points |

> **Cross-link:** For the three-tier transport model (local craft → cycler rendezvous → interplanetary cycler network), see **[Import Order & Cycler Models](../logistics/import_order_and_cycler_models.md)**.

### 4.2 Tug ↔ Mass Driver Relationship

- The Venus→Mars ballistic corridor uses mass drivers to launch frozen O₂/N₂ pods from Venusian processing infrastructure into the Martian atmosphere.
- Heavy tugs deliver the structural materials and propellant needed to build these mass drivers.
- Slag propellant economy enables tug operations without importing reaction mass, keeping the loop self-sustaining.

> **Cross-link:** For the full ballistic corridor mechanics (pod specs, launch architecture, reentry dispersion), see **[Venus–Mars Ballistic Corridor](../technical/venus_mars_ballistic_corridor.md)**.

### 4.3 Pre-Player Phase Gating

```
Sol bootstrap sequence (owner-confirmed 2026-11-21)
  └─ Luna foothold and industrial output
  └─ L1 Depot (Luna bulk materials + Earth specialized imports)
  └─ Second depot near LEO
  └─ Main station / shipyard infrastructure

Fleet scaling follows the required depot and shipyard dependencies.
  └─ Heavy Tugs manufactured ← propulsion economy begins here
  └─ Deep-space Cyclers manufactured

Phase 3: Mars-system foothold and orbital infrastructure
  └─ Heavy tugs deploy to Mars system
  └─ In-place moon development and smaller-body tug operations are evaluated separately
  └─ Atlas may be deployed as the seed/construction platform for whole-moon relocation
  └─ Atlas establishes engines and supporting infrastructure integrated directly into the target moon
  └─ The moon-integrated propulsion system performs the long-duration relocation burn
  └─ This Atlas mission is distinct from the Asteroid Relocation Tug; detailed engineering remains OPEN
  └─ HLT-Mk-II fleet (L1 built) operational

Phase 4: Belt Expansion & Asteroid Repositioning
  └─ Heavy tugs move to Main Belt
  └─ No-moon anchoring begins
  └─ Cycler network locks into place
```

---

## 5. OPEN Items — Missing Numbers & Undecided Design

| # | Item | Source Notes |
|---|------|-------------|
| **OPEN-1** | Exact Asteroid Relocation Tug mass thresholds by mark | The surviving Tug design supports smaller-object relocation but does not substantiate whole-moon relocation. Whole-moon relocation belongs to Atlas; numeric Tug thresholds and any later-mark extensions remain OPEN. |
| **OPEN-2** | Thrust figures, Isp, delta-v budgets per tug class | Delta-v formula present in pre-player pipeline but all values are **[PROPOSED / PLACEHOLDER]** and not game-validated. |
| **OPEN-3** | Fleet counts (how many HLTs, how many heavy tugs) | No fleet count numbers stated anywhere in wiki sources. |
| **OPEN-4** | Cost per tug class (GCC) | Mission cost tables exist in frozen docs but are not yet wiki-validated. |
| **OPEN-5** | Propulsion technology unlock conditions | Phase 1→2→3 progression described qualitatively; no explicit pre-player phase gates for propulsion tiers. |
| **OPEN-6** | Heavy Tug radiation exposure model values | Starsim page has **[PROPOSED / PLACEHOLDER]** survival probabilities (~10% unshielded, ~35% Al hull) for 100–500 day transit — not game-validated. |
| **OPEN-7** | Atlas seed-platform and moon-integrated propulsion architecture | Atlas must establish the capability to build propulsion engines and supporting systems directly into/integrated with the target moon. Engine layout, count, thrust, power, reaction mass, thermal rejection, construction sequence, and commissioning remain undefined. |
| **OPEN-9** | Hybrid tug propulsion and compatible-unit configurations | Modular port compatibility is described, but exact installed fits, supported combinations, and power/propellant interfaces remain to be verified. |
| **OPEN-10** | Phobos/Deimos mass and moon-relocation performance | Use Phobos = 1.0659 × 10¹⁶ kg and Deimos = 1.4762 × 10¹⁵ kg. A rough thrust/power scale estimate is not a validated design; required burn duration, thrust, engine count, power, and propellant/reaction-mass budgets must be calculated for the selected orbital objective. |
| **OPEN-8** | Cycler repeat periods and corridor parameters | Pre-player pipeline has a corridor table with **[PROPOSED / PLACEHOLDER]** repeat periods (73 h, 584 h, 26 mo, etc.) — not game-validated. |

### Resolved: Epstein Drive Purge

> **Status:** RESOLVED — purged for IP compliance.
>
> The term "Epstein drive" has been removed from all active documentation to prevent IP/copyright friction. Canonical project term is **Fusion Torch Drive** (`fusion_torch_engine`), per:
> - [`unit_and_manufacturing_blueprints.md`](../engineering/unit_and_manufacturing_blueprints.md) (line 196): *"Fusion Torch Drive (`fusion_torch_engine`) is the canonical reference for fusion-class propulsion."*
> - [`starsim_and_protection_classes.md`](../design/starsim_and_protection_classes.md) (line 229): *"The term 'Epstein Drive' has been removed from all active documentation to prevent IP/copyright friction."*
>
> The frozen doc `docs/architecture/stations/asteroid_relocation_tug.md` (line 38) still references "Epstein drives" in a tech-scaling table; this is legacy ore with no operational authority.

---

## 6. Harvested Sources

| Source | Content Used |
|--------|-------------|
| [`pre_player_era_logistics_pipeline.md`](./pre_player_era_logistics_pipeline.md) | HLT Mk tiers (Section 2.1), corridor tug classes, delta-v framework, slag propulsion economy concept |
| [`pre_player_era_logistics_station_construction_pipeline.md`](./pre_player_era_logistics_station_construction_pipeline.md) | L1 shipyard → Heavy Tug build pipeline, Rule B hollowing (30/70 split), Phase gating narrative |
| [`pre_player_era_logistics_architecture.md`](./pre_player_era_logistics_architecture.md) | HLT Mk tier table (build site, range, thermal/cryo capabilities), outer system transit trap, cycler solution |
| [`sol_system_reference.md`](../astronomy/sol_system_reference.md) | Main Belt heavy tug operations (Phase 4), asteroid relocation tugs role |
| [`starsim_and_protection_classes.md`](../astronomy/starsim_and_protection_classes.md) | Heavy Tug radiation exposure model (proposed values, marked OPEN) |
| `docs/architecture/stations/asteroid_relocation_tug.md` (frozen) | Propulsion technology progression (nuclear → fusion → continuous fusion), tug operational states, dual-operation modes, economic ROI framework |
| [`import_order_and_cycler_models.md`](../logistics/import_order_and_cycler_models.md) | Three-tier transport model, cycler/tug interaction, L1 depot hub role |

---

*Created 2026-11-11 as a dedicated home for propulsion classes and heavy-tug economy. Harvested from live wiki pages and one frozen architecture doc. No numbers invented — all gaps marked OPEN.*


## Owner-confirmed vehicle roles and industrial sequence (2026-12-04)

### HLT marks and harvesting sequence

- **HLT Prototype:** Experimental demonstration vehicle for the prototype launch; it is not HLT Mk1.
- **HLT Mk1:** Operational vehicle used during the Luna buildup precursor missions. It is not the Venus or Titan harvesting rework.
- **HLT Mk2:** Later Venus-harvesting capability, introduced sometime after the Luna base is inhabited and PSR ice mining has begun. Luna buildup continues in parallel. Venus CO₂ is delivered to Luna for Sabatier methane production using PSR-derived hydrogen; this enables full-scale lunar methane production and local HLT refuelling. The Mk2 launch timing remains OPEN — it is not tied to L1 Depot construction. Full-scale Luna methane requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂. Depot fuel supply during construction can use hydrolox-assisted logistics: Luna-based transports planned on hydrolox while available, an availability choice that reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2.
- **HLT Mk3:** Later Earth-led Titan-harvesting program. Its intended supply chain uses multiple remote harvesters to provide N₂ and hydrocarbons for Luna expansion, L1 shipyards, and new ships. It proceeds in parallel with Luna's shift to L1 shipyard construction after the depots are operational and methane production is ramping up. Exact deployment timing, harvester count, and throughput remain open.

The L1 Depot is built first, the identical near-LEO Depot second, and L1 shipyards third. The depots and lunar methane production are intended to reduce Earth-export costs. Earth exports continue to fill deficits at a cost; local production and remote harvesting reduce dependence rather than making imports impossible.

### Cycler, Tug, and Atlas distinctions

Cyclers are reusable transportation vehicles for recurring routes. They are never intended as permanent infrastructure. Early in a buildout, a cycler can deliver equipment and sometimes provide temporary staging or a foothold—for example, parking near Phobos or Deimos while mining operations are established. A temporary staging use does not reclassify a cycler as a station.

Conventional tugs can relocate suitable smaller asteroids, including asteroid-belt bodies, up to a size/mass limit that has not yet been established. They cannot move Phobos or Deimos. For Mars, tugs may assist moon/infrastructure buildout or bring suitable asteroids in for conversion.

Atlas is the vehicle's name; Moon Mover describes its intended role. It is much larger than cyclers and conventional tugs and is intended to move large bodies beyond tug capability, with Phobos and Deimos as planned example applications. Atlas remains in design; do not treat its propulsion architecture, performance, limits, build requirements, or deployment window as finalized. Earlier Atlas target-installed propulsion concepts remain candidate engineering approaches, not a settled specification.

### Legacy Tug construction guide — superseded and not validated (2026-12-19)

`docs/architecture/stations/asteroid_relocation_tug_guide.md` contains an older, overconfident Tug implementation narrative and must not be used as the current construction or performance specification. It misstates Phobos/Deimos masses by roughly six orders of magnitude, treats a roughly 10¹⁰ kg small-asteroid scale as “Phobos-sized,” and describes Tug capture/relocation of the natural Mars moons. The current owner-confirmed capability boundary is that Tug Mk1 can relocate suitable smaller asteroids within an as-yet-undefined capability limit, but cannot relocate Phobos or Deimos; those are Atlas-scale intended applications.

The guide also claims that the full Tug construction workflow and integration test are validated. That claim conflicts with the current repository: `spec/integration/tug_construction_integration_spec.rb` still has four pending examples, and the guide's named `l1_tug_construction_profile_v1.json`, `l1_tug_construction_manifest_v1.1.json`, and `asteroid_relocation_tug_bp.json` are absent at the paths the guide specifies. The Tug's current design/operational role must be kept distinct from a verified in-game construction pipeline. Do not rely on the guide's mass thresholds, mission-selection logic, Venus artificial-moon plan, cost/ROI figures, or claim of comprehensive integration validation.

After both depots are operational and methane production is ramping up, Luna's primary focus shifts to L1 shipyards while Earth develops HLT Mk3/Titan harvesting. After shipyards are complete, the production focus shifts to cyclers and tugs, with Atlas as a later large-body capability.


## Owner-confirmed HLT harvester evolution — 2026-12-08

The HLT harvesting designs evolved from local depot operations toward longer-range resource delivery to support Luna. Do not collapse this history into a rule that Mk1 cannot harvest at Venus or Titan, or that each chassis is permanently restricted to one destination.

### Original Mk1 harvesting fits remain valid

- **Mk1 Venus fit:** Can perform a Venus harvesting loop and return its resources to a Venus depot.
- **Mk1 Titan fit:** Can perform a Titan harvesting loop and return its resources to a Saturn-system depot.
- These original recommended fits remain useful design/test variants. They are not automatically part of the long-term Luna buildout fleet.

The Mk1 problem is the much longer hull trip required to deliver harvested resources directly to Luna. Cumulative cryogenic propellant boiloff over the extended mission made that arrangement impractical. This is a route/endurance/cryogenic-management limitation, not an inability to harvest at either destination.

### Why Mk2 and Mk3 were developed

Mk2 and Mk3 are **different HLT chassis**, not destination presets or Mk1 refits:

- **HLT Mk2 — Venus target design:** Developed to make the expanded Venus-to-Luna resource mission practical. Its integrated conventional solar generation must be designed to provide sufficient power for its operations. The modular solar rig is not compatible with this chassis/use case; atmospheric entry and the Venus operating environment are part of the vehicle design considerations.
- **HLT Mk3 — Titan target design:** Developed to make the expanded Titan-to-Luna resource mission practical. The earlier concept of using the modular solar rig to meet Titan harvester power demand was abandoned in favor of RTG-style power for the Titan HLT.
- The Mk2/Mk3 destination labels describe their intended development targets, not absolute destination locks. Once Mk3 exists, it may be assigned a Venus mission using a compatible Venus-style recommended fit in operational data. Likewise, operational data recommended fits describe equipment/configuration choices; they do not turn distinct chassis generations into the same physical vehicle.

### Campaign intent and AI Manager options

Luna is the priority. The planned expanded supply chain needs the Mk2 Venus capability and Mk3 Titan capability to bring the relevant resources to Luna. The Mk1 local-depot fits should be retained and tested, but their existence does not commit the long-term campaign or NPC corporations to operating them. An NPC might still choose a Mk1 local loop in another use case if acquisition, operating, or maintenance economics make it preferable.

The AI Manager should eventually evaluate chassis capability, compatible recommended fit, route length, depot availability, cryogenic losses/boiloff, power needs, endurance, resource demand, and total economics. It should not assume every supported variant is a mandatory campaign deployment, nor should it discard a valid legacy fit merely because a newer chassis exists.

This section records design evolution and intended option space. It does not establish final vehicle specifications, numerical performance, fleet counts, or a commitment to deploy every variant.
