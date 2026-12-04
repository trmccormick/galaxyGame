# Propulsion Classes & Heavy-Tug Economy

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-12  
> *Audit Summary:* Design intent specification. Code implementation pending or unverified as of audit baseline.
> *Owner clarification updated:* 2026-12-04. Conventional tugs move suitable smaller asteroids within a still-undefined size limit and cannot move Phobos or Deimos. Atlas is the much larger Moon Mover, intended to move bodies beyond tug capability, with Phobos and Deimos as intended applications. Atlas remains under design; target-installed propulsion is an exploratory concept, not a finalized architecture. Code implementation remains pending or unverified as of the audit baseline.

This page consolidates all still-valid material about propulsion classes (HLT tiers, tug technology progression) and the heavy-tug economy that operates across the pre-player pipeline, station construction pipeline, Sol system reference, and related pages. It covers what is stated in live wiki sources; gaps are marked **OPEN**.

## Current Ship-Class Set (DIRECTION)

The current general-purpose spacecraft families defined for the early design baseline are **HLT, Cycler, and Tug**. This is the current established set, not an exhaustive limit on future spacecraft families.

| Ship class | Design heritage and operating environment | Current role / construction direction |
|---|---|---|
| **HLT (Heavy Lift Transport)** | Surface-capable transport design originating in Earth cargo-lift requirements. Its design retains atmospheric entry and landing capability, including in later Mk versions. | Earth-to-orbit cargo lift and surface logistics, with adaptations for other transport and mission roles. The design is also useful for Mars surface operations. It may be manufactured away from Earth without changing its underlying design heritage. |
| **Cycler** | Space-only craft; does not need atmospheric entry or landing capability. | Long-range/interplanetary transportation on established routes. It can temporarily provide carrier services by transporting equipment and smaller craft. Initial cyclers are constructed in orbit at the Earth–Moon L1 shipyard. |
| **Tug** | Space-only craft; designed for orbital work rather than surface landing. | Heavy-duty orbital construction, body capture, station-keeping, and relocation of suitable smaller objects within the Tug's capability; whole-moon relocation is the Atlas seed-platform mission. Initial tugs are constructed in orbit at the Earth–Moon L1 shipyard. |

**Design heritage is not the same as manufacturing location.** An HLT built at an orbital or planetary shipyard remains an HLT whose architecture retains atmospheric-entry and landing requirements. Conversely, space-built craft that never land can omit those systems and devote their mass, volume, structure, and equipment to space operations. The tug and cycler are examples of this space-only design approach.

The HLT Mk1 is the initial established design for early precursor and Luna logistics. HLT Mk2 is the later Venus-harvesting program, and HLT Mk3 is the later Titan-harvesting program; neither harvesting role belongs to Mk1. Later marks are expected to retain the HLT's surface-entry and landing design requirement while improving range, cryogenic handling, shielding, payload, and other capabilities. Exact mark specifications remain subject to their vehicle-specific design work. They do not become equivalent to a purpose-built space-only craft.

Future space-only families are planned but not yet fully designed. These include dedicated **carriers** and different specialized **harvesters** intended for space construction and operation. They can be substantially larger than surface-capable HLTs because they do not have to accommodate Earth/Mars atmospheric entry and landing. A cycler may temporarily fulfill a carrier role until a dedicated carrier is designed and available; carrier is therefore a capability/operational role, not a permanent reclassification of the cycler.

The later Venus and Titan harvesting programs are assigned to HLT Mk2 and HLT Mk3 respectively. They are not early Mk1 missions. This assignment does not establish that all future harvesting craft must be HLTs, nor does it preclude dedicated space-built harvesting families. The distinction between an HLT configured for a defined mission and a future purpose-built space-only harvester must be maintained.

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

## Atlas Moon-Relocation Architecture — WORKING DIRECTION (2026-11-28)

Atlas is the seed/construction craft for whole-moon relocation, not a single vehicle carrying a complete engine capable of moving the moon by itself. It arrives at the target, anchors and prepares the site, processes local material, and establishes the manufacturing, power, and installation capability needed to build propulsion engines directly into and integrate them with the moon. The moon then functions as the long-duration propulsion platform.

This unifies the earlier moon-mounted propulsion discussions with the recovered Atlas operational concept: Atlas's industrial equipment and interfaces support on-site construction. The propulsion system is part of the moon's engineered structure rather than a Tug fit or a set of independent Tug-deployed surface modules. The exact relationship between embedded engines, structural mounts, distributed power plants, reaction-mass processing, thermal systems, and control infrastructure is not yet selected.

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
| **HLT Mk1** | Earth-produced | Flexible early transport craft; individual ships are fitted/configured for their assigned role, including local inner-system logistics and cargo. Venus atmospheric harvesting is a defined later optional fit for the initial Luna test profile, not the opening requirement. | Passive thermal protection; its cryogenic storage/boiloff performance is inadequate for the multi-year Titan harvesting mission. |

> **Cross-link:** For the pre-player pipeline and L1 shipyard construction context, see **[Pre-Player Era Logistics Pipeline](./pre_player_era_logistics_pipeline.md)**. Note: the initial Luna test profile prefers Earth-import CH₄/N₂; the Venus–Luna Sabatier loop is a later/alternate path, not a gate on early HLT ops.
> **Cross-link:** For cycler network integration (Tier 3 transport), see **[Import Order & Cycler Models](../logistics/import_order_and_cycler_models.md)**.


### Titan and Venus Atmospheric Harvesting: Defined HLT Configurations and Repeatable Mission Profiles (DIRECTION)

Titan and Venus atmospheric harvesting are **separately specified HLT harvesting configurations with repeatable mission profiles**. They are not merely a Venus craft plus a speculative future Titan module swap, and Titan is not an un-designed future mission concept. The uploaded craft operational data defines both recommended fits, operating properties, atmospheric inputs and outputs, storage policies, fuel-management rules, deployment locations, and research/boiloff gates. Their mission materials define deployment, harvesting, return, resource delivery, and turnaround workflows.

The two configurations share a common HLT harvesting architecture: an atmospheric harvester system, harvester units, methane propulsion, primary LOX and methane tanks, multipurpose cryogenic storage, navigation, power distribution, and fuel-transfer logic between storage and main tanks. They are configured for different atmospheric chemistry and resource objectives:

| Configuration | Mission processing fit | Harvesting and return objective |
|---|---|---|
| **Venus HLT harvester** | CO₂-processing/splitting equipment, with gas-separation equipment also appearing in the mission phase definition | Process atmospheric CO₂ to produce O₂/LOX for the craft's return fuel cycle; collect N₂ and other atmospheric gases for delivery. Methane is supplied before departure and replenished during turnaround. |
| **Titan HLT harvester** | Gas separators for the methane/nitrogen atmospheric stream; Titan's atmosphere does not provide oxygen | Recover and store CH₄ and N₂; use recovered methane to support the return fuel cycle and carry/import the required LOX because Titan cannot supply the oxidizer. |

The craft data gives the Titan fit three gas separators and four multipurpose cryogenic storage tank Mk2 units, with methane and nitrogen as stored outputs. The Venus fit specifies two CO₂ splitters and four multipurpose cryogenic storage tanks, with O₂ and N₂ as outputs and CO storable when its value is positive. The Venus mission phase file also calls for three gas separators in addition to two CO₂ splitters. Both configurations define transfer permissions for LOX and methane from storage tanks to the main tanks, with storage-first balancing priority. These are complete configuration and operating-profile definitions, not a single unelaborated processing-module proposal.

The repeatable mission-cycle intent is also explicit:

- **Venus:** depart with methane and additional methane reserves in multipurpose cryogenic tanks; harvest the CO₂-rich atmosphere; process CO₂ to produce and liquefy O₂; transfer generated LOX to the main tank; retain N₂ and selected raw gases. The harvesting assignment repeats; its operating base and return destination evolve with infrastructure rather than remaining permanently fixed. The initial craft is constructed on Earth and makes its first deployment from Earth to Venus, then returns to Luna for turnaround. Subsequent sorties use Luna as the operating base until the L1 Depot is available; after that, the craft docks at L1 instead of returning to Luna. Once Venus has a suitable depot, the harvester docks and offloads locally at Venus, then continues its harvesting cycle from that base. Gas transport from Venus to other destinations becomes a separate logistics assignment rather than part of the harvester's recurring route.
- **Titan:** depart with the required LOX reserve and methane; harvest Titan's atmosphere; separate and store methane and N₂; transfer recovered methane from storage to the main methane tank as required; return to Luna with methane and atmospheric cargo; offload and replenish the LOX reserve and other consumables for the next sortie. The mission summary explicitly allows later LOX resupply from Luna, Venus, or other developed Saturn-system sources, reducing dependence on Earth.

**Venus gas logistics and tanker progression — ESTABLISHED INTENT (2026-11-25):** The HLT Mk1 is the initial available option and is sufficient to bootstrap Luna's early gas and logistics requirements. Its long, surface-capable hull is not an efficient architecture for long-haul bulk-gas transportation, but it remains useful for local transfers, including moving harvested gases from Venus atmospheric operations to a Venus Depot. The Mk1 therefore remains useful after larger craft become available; it is not discarded or made universally obsolete.

As industrial infrastructure expands, larger craft can be built and serviced at shipyards that have the necessary capability. L1 is the first planned deep-space shipyard; later capable shipyards at Mars and Venus can independently construct and service larger spacecraft. The exact unlock criteria, shipyard capability levels, and specifications for later HLT marks remain OPEN.

Long-haul gas transport should use a purpose-built, specialized gas tanker rather than relying on the HLT Mk1. The tanker loads gases at a depot, rendezvous and docks with an interplanetary cycler for the long transit, then undocks during the destination approach and completes the local delivery leg to the receiving depot. The exact relationship between this specialized tanker design and future HLT marks (a tanker variant versus a separate space-only craft family) remains OPEN. The tanker and cycler are separate assets with coordinated but distinct missions; docking, shared transit, undocking, and final delivery are explicit navigation events.

The historical Titan design constraint remains relevant but must be stated accurately: the initial HLT Mk1 cryogenic arrangement was considered inadequate for the long Titan mission because of cumulative boiloff. That limitation explains the original operational sequencing and cryogenic/research requirements; it does **not** mean the Titan harvesting craft and repeatable mission profile were never designed. The supplied Titan craft data identifies a Titan harvesting program research requirement and a boiloff-enforcement gate at Phase 12 and later. Its note refers to Mk3 cryogenic storage/cooling at 0.07% daily loss, while its recommended fit names Mk2 multipurpose cryogenic tanks. This internal tier discrepancy must remain OPEN pending reconciliation; do not convert it into a claim that the craft configuration itself is undefined.

PSR ice mining begins with the first human mission. Water processing and electrolysis provide H₂/O₂; as liquefaction, cryogenic storage, transfer, and supporting infrastructure become available, this production supports hydrolox for Luna-built transport working with mass-driver infrastructure to deliver lunar materials toward L1. Initial N₂ and CH₄ remain Earth imports. Later HLT Mk2 Venus harvesting supplies CO₂ and some supplemental N₂ for local Sabatier methane production using PSR-derived H₂. HLT Mk3 later supplies Titan hydrocarbons and N₂. Production rates, storage losses, throughput, and economics require simulation and validation.

**Source reconciliation / OPEN:** the uploaded craft data lists four multipurpose cryogenic tanks for each configuration, while both mission summaries describe five MP-CSTs and approximately 50,000 kg of additional fuel/LOX storage. The Venus phase file deploys three gas separators plus two CO₂ splitters, while the Venus recommended fit lists the two CO₂ splitters but not the three gas separators. The Titan craft data's Mk2 tank identifier conflicts with its Mk3 cooling/boiloff note. Mission-profile files also reference legacy manifest/task-list filenames that do not exactly match all uploaded versioned files. Preserve these differences for source reconciliation rather than silently selecting one value. Other quantities in the summaries (fuel loads, payload estimates, transit assumptions) are design inputs, not automatically validated game constants.

The currently documented Titan and Venus harvesting craft are HLT configurations with defined mission profiles. This reflects the established early mission designs; it does not make HLT the universal architecture for atmospheric or resource harvesting. Future space-only harvesting craft are a planned separate family, with their own size and design assumptions. Their detailed classes, configurations, and specifications remain OPEN.

### Exploratory HLT mark progression for target-specific harvesting (PROPOSAL — 2026-11-28)

The owner is exploring a target-oriented evolution of the HLT family rather than assuming the initial Mk1 configuration is suitable for every harvesting destination. The current path to investigate is:

- **HLT Mk1 — Luna / initial operations:** retain the established early transport role and its current methane-dependent logistics. Early Venus harvesting is deferred from the initial Luna mission progression; this does not erase the existing Venus harvesting design material or rule out later Venus operations.
- **HLT Mk2 — Venus harvesting:** explore adapting the HLT for the Venus environment and atmospheric-harvesting mission, including the equipment, storage, thermal management, endurance, and processing needed to recover useful atmospheric resources and produce some of the propellant required by the craft.
- **HLT Mk3 — Titan harvesting:** explore a further target-specific adaptation for Titan, including the extended mission duration, cryogenic storage and boiloff management, atmospheric processing, and recovery of local methane to supply part of the craft's fuel demand. Titan does not provide atmospheric oxygen, so the required oxidizer remains a separate supply/production problem.

The harvesting concept is that each target-adapted craft should be able to use resources available at its destination to produce or replenish **part** of its own propellant where practical. This is not a claim of complete fuel independence: the usable products, conversion equipment, energy requirements, oxidizer supply, storage losses, return reserves, and imported propellant balance must be evaluated separately for Venus and Titan. For example, Venusian CO₂ processing can provide oxygen/LOX, but a complete methane loop requires a hydrogen source; Titan provides methane but not the oxygen oxidizer.

This is an **exploration and design path**, not a finalized Mk specification or a commitment that all HLTs must use the same propulsion or processing fit. The **Mk designation identifies the platform class / technology generation; the fit identifies its intended use**. A fit selects the harvesting equipment, processing systems, tank and cargo arrangements, propulsion/refueling provisions, and mission-specific equipment. Each mark should be capable of performing its intended role efficiently while retaining the ability to be reconfigured for compatible secondary roles. A Mk3 configured for Venus harvesting is not invalid merely because Titan is its intended specialization; compare the resulting capability and delivered economics rather than treating destination as an exclusive class restriction. The Mk2 and Mk3 equipment fits, propulsion changes, tank arrangements, processing capacity, mission profiles, and degree of local propellant production remain open for design and validation. Existing craft data and mission profiles are design inputs to reconcile during that work, not proof that the proposed mark progression is implemented or fully validated.

### Depot-first refueling and the initial Mk2 deployment (PROPOSAL — 2026-11-28)

The Titan harvesting program is a later deployment that benefits from the orbital depot network being operational and stocked. HLT Mk2 Venus harvesting is different: it arrives sometime after habitation and the start of PSR mining, while Luna buildup continues, and should be available before or during L1 Depot construction to enable full-scale lunar methane production and local HLT refuelling. The depot network supports later refuelling and logistics; its complete construction is not a prerequisite for beginning Venus harvesting.

The HLT is built and initially fueled on Earth. On its outbound trip, the initial HLT Mk2 Venus deployment may use otherwise mostly empty **multi-use tank capacity to carry additional methane cargo from Earth to the LEO Depot**. At LEO, it transfers that methane cargo into depot storage; it does **not** load that cargo from the depot. The craft then takes on **Luna-supplied LOX** from the depot network before departing for Venus. The methane cargo is separate from the Mk2's own initially loaded mission propellant. This is a way to use spare capacity on an already-required Earth launch, not a replacement for the early dedicated Mk1 tanker operation.

The same supplemental depot-resupply opportunity can apply to HLT Mk3 deployments to Titan: carry surplus methane in otherwise underused multi-use tanks and transfer it to LEO depot storage. This is useful while lunar methane production is insufficient; once Luna can supply the required methane inventory, the Mk3 need not import methane cargo from Earth and that capacity can be allocated to other useful needs. In either case, the Titan mission receives its LOX through the depot network, with Luna as the intended source.

The depot network must be operational before these later missions deploy, and must have the storage and transfer capability to accept methane cargo and supply lunar-produced LOX. HLT Mk1 tankers establish and maintain the early depot supply network; Mk2/Mk3 cargo deliveries supplement that operation rather than replacing it. Luna is intended to produce LOX from PSR water-ice resources and can also manufacture methane using imported CO₂ and hydrogen derived from lunar water ice. Titan's primary resource-export objective remains nitrogen, with methane as a valuable secondary resource for Luna. Earth remains a fallback source for methane and imported CO₂ while lunar production scales.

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

Heavy tugs (specifically the **Asteroid Relocation Tug** class) are manufactured at L1 shipyards in Phase 2 and deploy to the Martian system in Phase 3. Their roles span:

| Mission | Description | Phase |
|---------|-------------|-------|
| **Smaller-asteroid relocation** | Capture and relocate suitable smaller asteroids within the tug's capability; the Mk1 can support this scale of relocation, including a possible belt-asteroid shell/foundation for Venus stations | Phase 3–4 |
| **Atlas moon-relocation seed mission** | Atlas prepares the target and establishes engines and supporting infrastructure integrated directly into the moon; the moon performs the long-duration relocation burn | Long-term option; engineering OPEN |
| **Belt Capture** | Move into the Asteroid Belt to capture raw asteroids (Ceres, 16 Psyche-class bodies) | Phase 4 |
| **No-Moon Anchoring** | Reposition asteroids into orbit around moonless bodies (Venus, Eden, System B) as physical structural anchors for AWS/WS stations | Phase 4 |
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
| **Role** | Build infrastructure, capture/relocate bodies, shuttle cargo | Permanent interplanetary transit backbone |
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
- **HLT Mk2:** Later Venus-harvesting capability, introduced sometime after the Luna base is inhabited and PSR ice mining has begun. Luna buildup continues in parallel. Venus CO₂ is delivered to Luna for Sabatier methane production using PSR-derived hydrogen; this enables full-scale lunar methane production and local HLT refuelling. It should be available before or during L1 Depot construction, before full-scale methane production.
- **HLT Mk3:** Later Earth-led Titan-harvesting program. Its intended supply chain uses multiple remote harvesters to provide N₂ and hydrocarbons for Luna expansion, L1 shipyards, and new ships. It proceeds in parallel with Luna's shift to L1 shipyard construction after the depots are operational and methane production is ramping up. Exact deployment timing, harvester count, and throughput remain open.

The L1 Depot is built first, the identical near-LEO Depot second, and L1 shipyards third. The depots and lunar methane production are intended to reduce Earth-export costs. Earth exports continue to fill deficits at a cost; local production and remote harvesting reduce dependence rather than making imports impossible.

### Cycler, Tug, and Atlas distinctions

Cyclers are reusable transportation vehicles for recurring routes. They are never intended as permanent infrastructure. Early in a buildout, a cycler can deliver equipment and sometimes provide temporary staging or a foothold—for example, parking near Phobos or Deimos while mining operations are established. A temporary staging use does not reclassify a cycler as a station.

Conventional tugs can relocate suitable smaller asteroids, including asteroid-belt bodies, up to a size/mass limit that has not yet been established. They cannot move Phobos or Deimos. For Mars, tugs may assist moon/infrastructure buildout or bring suitable asteroids in for conversion.

Atlas is the vehicle's name; Moon Mover describes its intended role. It is much larger than cyclers and conventional tugs and is intended to move large bodies beyond tug capability, with Phobos and Deimos as planned example applications. Atlas remains in design; do not treat its propulsion architecture, performance, limits, build requirements, or deployment window as finalized. Earlier Atlas target-installed propulsion concepts remain candidate engineering approaches, not a settled specification.

After both depots are operational and methane production is ramping up, Luna's primary focus shifts to L1 shipyards while Earth develops HLT Mk3/Titan harvesting. After shipyards are complete, the production focus shifts to cyclers and tugs, with Atlas as a later large-body capability.
