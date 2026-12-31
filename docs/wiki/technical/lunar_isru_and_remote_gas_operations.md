# Lunar ISRU and Remote Gas Operations

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-26
> *Audit Summary:* Design intent confirmed for lunar ISRU workflows; not all described operational connections verified in code.

> **Status:** Consolidated current Luna ISRU, fuel, and logistics design intent with explicit implementation boundaries. This page is self-contained for the current direction; it does not claim that every described workflow is implemented.
>
> **Scope:** Surface volatile extraction, gas buffering and separation, infrastructure routing, remote atmospheric-gas deliveries, and the operational decisions needed to sustain the Luna base.
>
> **Related:** [ISRU Fabrication Chain](isru_fabrication_chain.md), [Atmospheric Harvesting](../infrastructure/atmospheric_harvesting.md), [Precursor Mission Deployment](precursor_mission_deployment.md), [AI Manager](../services/ai_manager.md), [AI Manager Economic Loops](../logistics/ai_manager_economic_loops.md), [EAP and AI Manager Escalation](../logistics/eap_and_ai_manager_escalation.md).

---

## Luna build baseline and parallel mission execution — owner clarification, 2026-12-27

The Luna construction program is **mostly fixed at the architectural level**. Treat the established Luna build as the baseline for mission planning and documentation, not as an open-ended design that must be reconsidered whenever later logistics or industrial programs are discussed. Remaining questions concern detailed equipment compatibility, capacity, mission allocation, and execution timing—not whether the core Luna build should be redesigned.

The current mission-role boundaries are:

- **Precursor 1:** Establishes the initial tank-farm and industrial foundation. Its ISRU/construction work includes producing the protective shells around the tank farm. The planned power and construction package remains subject to the active power audit.
- **Precursor 2:** Establishes the lava-tube settlement setup, including inflatable habitat/storage infrastructure, and carries the third fission unit.
- **Main 3D printer:** Its relevant outputs include I-beams for the structural array that mounts solar panels, plus regolith-derived panels primarily needed for lava-tube construction. The printer's placement in Precursor 1 or Precursor 2, and whether the additional solar farm must be online during Precursor 1, remain questions for the active power audit. Do not silently settle that allocation in other documents.
- **Human-rated mission:** Carries the first PSR ice-mining equipment; PSR mining begins with the first crew, not during either robotic precursor mission. The expected operating model uses two human-rated craft together at the lunar surface for recurring crew rotations and resupply, analogous to the ISS logistics model.
- **Reusable robotic logistics:** Precursor 1, Precursor 2, and the methane tanker return to Earth, are serviced, and are reused for subsequent cargo missions. The tanker initially supplies methane; lunar ISRU supplies LOX. This is an ongoing resupply loop, not a one-time return arrangement.

The local propellant and export path is also part of the established architecture. PSR water supports local H₂ production; local oxygen production supplies LOX. Hydrolox provides a lunar-produced propellant option for lunar-built material transports, working with mass drivers to export bulk lunar materials. Methane remains Earth-supplied initially and transitions toward local production as PSR-derived H₂ and Venus-harvested CO₂ become available. **Local methane production is not a prerequisite for beginning LEO/L1 depot construction.**

The strategic orbital milestones remain **Earth–Moon L1 Depot first, an identical near-LEO Depot second, then L1 shipyards**. The lunar material-export system—mass drivers and hydrolox transports—supports construction of those depots and later shipyard infrastructure. Once the shipyards are available, they enable construction of tugs and cyclers.

These milestones and mission roles do not impose a single global mission queue. Multiple mission plans and development programs may run concurrently whenever their own prerequisites, resources, equipment, and transport capacity are available. The AI Manager coordinates dependencies and shared resources; it should not block an otherwise-ready program merely because another broad mission plan remains active.

### Equipment allocation notes (2026-12-27)

- **Early general printer:** one `3d_printed_fabricator_mk1` produces I-beams, panels, and mixed structural pieces. Its P1-versus-P2 placement remains **OPEN** pending the power audit; the additional solar farm's placement/timing follows that audit as well.
- **Later industrial printer:** `planetary_i_beam_printing_unit` is dedicated to mass production of I-beams when demand is continuous. It is later capability, **not part of Demo, P1, or P2**.
- **Large-format construction printer:** `regolith_shell_printer_mk*` is a separate boom-mounted construction printer. Its first job is protective tank-farm shells, but its intended role is broader than tanks. The current working name/ID rename is **PENDING**; do not invent a final name in this edit.
- **Craft and early surface power are distinct from the settlement grid:** RTG is craft backup. Hull solar is for craft that do not enter an atmosphere; use a deployable solar wing where hull solar is inappropriate. HLT hop/return uses battery power. At the surface, fitted hull solar plus **4× compact solar panels on the craft frame** provide the initial boost until fission is deployed.
- **Owner-confirmed settlement fission allocation:** P1 receives the second fission unit and P2 the third. The Prototype retains RTG standby and the compact-frame solar bridge. Mission manifests/profiles remain drafts and may lag this intent; do not change the allocation to match older `solar_primary` profile text.

- **Precursor 1 minimum delivery:** P1 must deliver the PVE + TEU ISRU chain (including gas conversion as needed), the surface tank farm, protective printed shells around those tanks, and enough power to run that minimum package. The owner-assigned source is the **second fission unit**. Craft hull solar plus 4× compact panels on the frame are the initial surface bridge until fission is online. A settlement solar farm and the early general fabricator are **not P1 minimum requirements**; they may remain on P1 or move together to P2 after the power audit.
- **Tank/shell order:** deploy the inflatable tanks; operate the PVE/TEU chain to partially fill/inflate them with process product; then have the large-format boom printer build their protective shells. Do not schedule shell printing around empty, unused tanks.
- **Regolith feedstock:** raw regolith is a bootstrap fallback and can be used by most processes. Prefer feedstock with large particles and volatiles removed, yielding a finer, more consistent, less-sharp material; process heating also helps condition/reshape it. Depleted/processed feed is preferred for print quality, but depleted feed is not a hard prerequisite for shells.
- **Precursor 2 tube tank farm:** print the tank-farm mounts on P2 as a construction job; they are not separate pre-built mount cargo. Mk1 multi-purpose cryogenic tanks (including N₂ tanks) still fly as cargo. After mounts are printed, move the tanks into the tube farm to support habitat inflation. Full lava-tube sealing remains later intent, not a P2 success criterion.

## Owner-confirmed Luna mission, fuel, and logistics progression — 2026-12-04

This section records the current owner-confirmed direction and supersedes earlier statements on this page that place PSR mining in a pre-crew period, make Venus/Titan harvesting an early Luna prerequisite, or leave the lunar transport propellant choice wholly open.

### Precursor missions and first human mission

- Robotic precursor missions progressively deliver and deploy the equipment, structures, supplies, and infrastructure needed to make the initial Luna base human-habitable. They do **not** begin PSR ice mining.
- Initial nitrogen (N₂) and methane (CH₄) are imported from Earth. The early settlement must not depend on Venus or Titan deliveries.
- The first human mission marks the beginning of PSR ice mining. Mining equipment and the necessary support systems must be included in the mission-readiness plan so the crew can start the operation on arrival.
- Water extracted from PSR ice is processed and electrolyzed to produce hydrogen (H₂) and oxygen (O₂). This water-derived hydrogen is the planned basis for lunar hydrolox production; do not substitute regolith/solar-wind hydrogen for the PSR-water pathway without an explicit separate design decision.
- The crew's arrival does not stop robotic work. Robots continue sealing and developing the Luna lava tube while human operations, resource production, and industrial construction proceed in parallel.

### Fuel and chemical-production progression

- **Initial propellants and atmosphere gases:** Earth imports provide early CH₄ and N₂. Luna's available local oxygen-production pathways support oxygen/LOX as equipment and production capacity come online.
- **Hydrolox:** PSR water processing and electrolysis provide H₂ and O₂. As the supporting equipment, cryogenic storage/handling, and production capacity become available, Luna can produce LH₂/LOX for suitable lunar-built transport.
- **Lunar transport:** The planned Luna-built material-transport system uses hydrolox and mass-driver infrastructure to move locally produced materials toward L1. These reduce the need to consume imported methane for lunar bulk-material movement. The precise division of work between mass drivers and hydrolox-powered vehicles, vehicle design, payload, throughput, and refueling arrangements remain to be engineered.
- **Methane:** Local methane production is a later capability. HLT Mk2 Venus harvesting supplies CO₂ and some N₂; the Venusian N₂ is supplemental and must not be assumed to meet the settlement's full nitrogen requirement. CO₂ delivered to Luna combines with H₂ derived from PSR water through the Sabatier reaction:
  `CO₂ + 4H₂ → CH₄ + 2H₂O`.
  The water coproduct can be returned to the water-processing loop.
- **Titan:** HLT Mk3 later supplies hydrocarbons and N₂. Do not make Titan harvesting or Titan-derived supplies a precursor or first-human-mission dependency. The processing route and allocation of Titan hydrocarbon species remain to be defined.

### Concurrent industrial and orbital development

After Luna is operating with its first crew and H₂ production, human operations, robotic lava-tube development, local manufacturing, and transport development can continue concurrently wherever their actual resource and equipment dependencies permit. The strategic orbital infrastructure milestones remain ordered: first the L1 Depot, then an identical depot near LEO, then the L1 shipyards. This milestone order does not require every contributing workstream to run sequentially.

The mission audit must determine, for each delivery, which equipment and parts arrive from Earth, which components can be made from lunar materials, when each production capability can be commissioned, and which resource reserves are needed. Exact payload quantities, production rates, equipment counts, vehicle performance, and schedules are not established by this direction and must be derived from verified blueprints, operational data, code, and mission constraints.

## 1. Operational Context

Luna is the first complete operational benchmark for the settlement simulation and AI Manager. The objective is not just to deploy equipment or demonstrate isolated ISRU output. The operation must coordinate:

- Surface construction, power, life support, storage, maintenance, and production.
- Earth-side procurement and resupply, including shipment timing and available USD.
- Remote atmospheric harvesting is a later resource-expansion path: HLT Mk2 is assigned to Venus and HLT Mk3 to Titan after Luna is established and operating. Early CH₄/N₂ prefer Earth imports (see the current vehicle and supply roles below and [Skimmers & mixed volatiles](../logistics/skimmer_and_mixed_volatiles.md)).
- Fuel production, storage, consumption, and transport loops.
- Crew survival and continuity during delays, equipment failures, and shortages.
- Revenue and available cash sufficient to pay for purchases; the AI Manager must not assume unlimited funds.

The Rake-driven Luna operation is a reference baseline for validating outcomes. It is not the AI Manager's permanent operating script. The AI Manager must ultimately plan and manage the operation independently, including under changed conditions.


### Earth–Luna infrastructure objective and operating model

**OWNER-CONFIRMED STRATEGIC REQUIREMENT — 2026-11-23**

The initial Earth–Luna buildout is a connected industrial, logistics, and spacecraft-construction system. It is not a standalone lunar settlement exercise, and lunar self-sufficiency is not the final objective. The required strategic progression is:

1. **Luna industrial base:** establish and continually expand the settlement's ability to harvest resources, process feedstocks, fabricate materials and components, maintain equipment, support its crew, and produce useful propellant. Earth imports remain necessary where local capability is not yet available or economical.
2. **Earth–Moon L1 Depot:** build the first depot using Luna-produced materials and propellant together with high-technology equipment and components imported from Earth. It supports lunar and onward logistics.
3. **Near-LEO Depot:** build the distinct Earth-side depot second. It supports refueling, cargo transfer/offload, and reducing the cost of launching onward cargo and propellant from Earth's surface.
4. **Orbital shipyards:** establish shipbuilding and spacecraft-support capacity after the two depot capabilities are in place.
5. **Mars expansion:** proceed to the next major expansion objective after this Earth–Luna industrial and orbital infrastructure has been established.

This order is a locked strategic dependency, not a fixed sequence of every individual task. Luna harvesting, fabrication, construction, maintenance, Venus harvesting, transport, resupply, and fuel production are expected to overlap whenever their actual dependencies, available assets, and resource constraints permit. The AI Manager must maintain existing operations while building the throughput and infrastructure needed for the next objective. It must not wait for an entire broad mission to finish before scheduling unrelated productive work.

The AI Manager's normal operating loop belongs in gameplay. Simulation-time checks and event/condition evaluations identify when time-dependent work becomes due; the AI Manager evaluates the world and determines what work should happen; Sidekiq executes eligible asynchronous tasks concurrently; results and changed game state return to the AI Manager for continued evaluation. A launch-window check or elapsed production interval, for example, need not itself become a background job. Sidekiq is for delegated work, not a replacement for simulation-time processing or AI decision-making.

Rake scripts and integration tests are development/validation instruments. They can establish test conditions, exercise services, and record benchmark outcomes, but they are not the in-game operating mechanism and must not hardcode the strategic progression as the AI Manager's only execution recipe. The AI Manager should learn and compose available capabilities to pursue these fixed objectives under changing conditions.

The L1 and near-LEO depots are separate required milestones with distinct roles; references that combine them, reverse their order, or place shipyards before the second depot are stale relative to this owner-confirmed progression. The exact build plans, task combinations, concurrency, costs, yields, and schedules remain matters for simulation and operational evaluation.

### Lunar-built orbital materials transport — planned progression

**OWNER-CONFIRMED LOGISTICS REQUIREMENT — 2026-11-28**

The initial Earth-to-Luna cargo system and the later export of Luna-produced materials to orbit are distinct transport requirements.

- **Initial Earth supply:** The HLT Mk1 and its mission-specific variants are initially built on Earth and bring cargo from Earth to support the Luna buildout. The variants reuse the HLT chassis with different fittings; they do not change the HLT's fundamental Earth-origin cargo-transport purpose. The HLT tanker variant is intended to carry gases for depot replenishment.
- **Lunar industrial transition:** After Luna has established sufficient industrial, manufacturing, maintenance, and spacecraft-support capability, plan a new, purpose-built lunar-constructed transport platform for moving Luna-produced materials and propellant from the lunar surface to orbital destinations.
- **Dedicated bulk transport:** This lunar-built platform is expected to be substantially larger than the HLT. It is not simply another HLT variant and should not be constrained by the HLT chassis, Earth-landing capability, or Earth-to-Luna cargo mission.
- **Initial destinations and cargo:** Orbital depots and construction sites are the intended recipients. LOX is an explicit example of lunar-produced cargo; the platform should also support other suitable lunar-produced bulk materials as the industrial base grows.
- **Manufacturing progression:** The initial purpose of Luna's 3D printers is to support construction and expansion of the lava-tube settlement, producing components such as I-beams, panels, reinforcement, and other settlement structures. As Luna's industrial base grows, that manufacturing capability can expand and transition toward producing components and larger assemblies for orbital construction. This is a progression from building out Luna's own settlement to supplying infrastructure beyond the lunar surface.
- **Manufactured structures and export:** The larger lunar-built transport platform may carry large or complete printed structural assemblies to orbit, including pieces too large for the HLT Mk1 to transport. This can let Luna manufacture and export substantial orbital-construction elements rather than relying only on small components assembled in orbit. The exact size, degree of completion, and handling method of transported assemblies remain open.
- **Operating model:** The platform is a space logistics vehicle for lunar exports. It is not intended to land on Earth; it returns to Luna for loading, servicing, and turnaround as its design and operating architecture permit.
- **Timing:** This capability can be developed after the Luna buildout and before the L1 shipyards are established. It is a bridge between surface industrial production and the later orbital shipbuilding infrastructure, not something that must wait for the L1 shipyards.

This is a planned capability and transport requirement, not an existing blueprint or finalized specification. Vehicle architecture, payload, propulsion, lunar launch/landing interface, loading equipment, turnaround, and economics remain OPEN for mission-driven design. Do not silently assign this role to the HLT Mk1 or the Asteroid Relocation Tug.

#### Propulsion and propellant — hydrolox for lunar-built material transport (OWNER-CONFIRMED DIRECTION — 2026-12-04)

The planned Luna-built material-transport system uses hydrolox (LH₂/LOX) together with mass-driver infrastructure to deliver Luna-produced materials toward the L1 Depot. This local transport capability reduces the need to consume imported methane for lunar bulk-material movement; methane remains relevant to other craft and later resource loops.

PSR water is the planned hydrogen source: extract and process water ice, then electrolyze it to recover H₂ and O₂. The oxygen side may also be supplemented by established lunar oxygen-production pathways where suitable. Hydrolox production is not available merely because water exists in the ground: the mission and industrial plan must account for mining and water processing, electrolysis, gas conditioning, liquefaction, cryogenic storage, transfer, power, thermal management, and maintenance.

Mass drivers and hydrolox-powered transport are both part of the planned lunar-to-orbit logistics capability. Their exact division of roles, vehicle architecture, payload, throughput, launch interface, capture/receiving systems, tank design, propellant reserves, turnaround, and economics remain to be engineered. Do not assume the HLT Mk1 performs this role, and do not treat hydrolox as a universal replacement for methane across all craft.

The mission audit must identify which early missions deliver the enabling equipment, which supporting structures or components can be manufactured locally, and what capacity is needed before regular L1 deliveries are practical.

### Initial crew-supported settlement and robotic lava-tube development

**OWNER-CONFIRMED INITIAL DEPLOYMENT INTENT — revised 2026-12-04**

The precursor missions establish enough surface capability, imported supplies, equipment, and infrastructure for the first human mission. They do not need to finish and pressurize the entire lava tube before people arrive, and they do not begin PSR ice mining.

The first human mission begins PSR water-ice mining. The mission plan must include the mining equipment and supporting power, handling, processing, storage, and safety systems required to start that operation. Water processing and electrolysis then provide the planned H₂ and O₂ production pathway. Earlier precursor deliveries may prepare supporting infrastructure and power, but the mining operation itself begins with the crew's arrival.

Robotic construction continues work on the Luna lava tube in parallel with crew occupancy and PSR mining. Robots progressively seal and develop the larger protected geological volume while the crew operates from the initial occupied habitat modules. The crew's arrival does not imply that the whole tube is complete, pressurized, or composition-conditioned.

Human operations, robotic construction, water extraction, electrolysis, local manufacturing, and logistics expansion are concurrent workstreams where their actual dependencies allow. The mission sequence must distinguish required prerequisites from work that can proceed alongside other activities.

### Luna buildout as a multi-profile experiment

Luna is a required strategic infrastructure objective and the first integrated settlement benchmark. In-game profiles may compare viable combinations of Earth imports, local ISRU, manufacturing, and investment timing, but they must preserve the current owner-confirmed milestones and resource-source constraints.

The initial Luna profile imports N₂ and CH₄ from Earth. HLT Mk1 supports the early precursor and Luna logistics work; it does not perform the later Venus or Titan harvesting missions. HLT Mk2 is developed specifically for Venus harvesting after the settlement is established and operating. It delivers CO₂ for lunar methane synthesis and some N₂ as a supplemental source, not an assumed complete nitrogen supply. HLT Mk3 is developed specifically for later Titan harvesting, delivering hydrocarbons and N₂. These later harvesting programs are not prerequisites for the first human mission.

The first human mission starts PSR ice mining and the water-to-H₂/O₂ production pathway. Mission profiles may compare how early precursor deliveries prepare the site and which equipment is delivered with the crew, but they must not move the start of PSR mining into the robotic precursor period.

### Initial test profile — Earth-supported volatiles (revised owner direction — 2026-12-04)

The initial Luna precursor and first-human-mission profile is Earth-supported for imported nitrogen and methane. It does not rely on Venus or Titan harvesting.

- **Earth imports:** Supply N₂ for the initial habitat atmosphere and CH₄ for early craft/operational requirements. Import timing and reserve quantities must be calculated against the mission manifests and consumption model.
- **Local oxygen:** Develop the available lunar oxygen-production pathways from regolith/oxide processing and, after the first crew begins PSR mining, from water processing/electrolysis. Keep the distinct feedstocks and outputs visible in the inventory and production model.
- **PSR water mining:** Begins with the first human mission. The first crew mission includes the mining equipment and support needed to start extraction. Robotic precursor missions may prepare access, power, storage, handling, and construction infrastructure, but do not begin mining.
- **Hydrolox:** As PSR water processing and electrolysis equipment, conditioning, liquefaction, cryogenic storage, and transfer capacity come online, Luna can produce LH₂/LOX for the planned lunar-built transport and mass-driver logistics.
- **Methane:** Local methane production is later, after Venus CO₂ deliveries become available from HLT Mk2. Until then, early methane requirements remain Earth-supplied.
- **Titan:** No Titan-derived supply is required for the initial Luna profile or first human mission. HLT Mk3 is a later harvesting program.

Storage options and mission quantities must be selected from actual blueprints, operational data, payload constraints, consumption, and production capacity. This profile is the baseline for mission planning, not a claim that all production or storage pathways are implemented.

### Later atmospheric-resource programs — Venus Mk2 and Titan Mk3

These programs expand an already operating Luna settlement. They are not prerequisites for the robotic precursor missions or the first human mission.

#### HLT Mk2 — Venus CO₂ and supplemental N₂

- HLT Mk2 is developed specifically for Venus harvesting after Luna is established and operating.
- The craft harvests the actual Venus atmospheric mixture rather than assuming a selectively captured fixed CO₂/N₂ recipe. Delivered constituent masses must be calculated from the atmosphere at the time of harvest and the craft's actual extraction, storage, processing, transit, and loss behavior.
- The Luna-bound resource objective includes CO₂ for methane synthesis and some N₂. Venusian N₂ is supplemental; the plan must not assume that it supplies the full nitrogen requirement.
- On Luna, delivered CO₂ combines with H₂ derived from PSR water through the Sabatier reaction to produce CH₄ and water. The water coproduct can be recycled through the water-processing system.
- The Mk2's onboard processing and fuel-support fit must preserve the required delivered CO₂ feedstock. Do not assume that the craft manufactures methane or that all captured CO₂ is consumed onboard. Any onboard CO₂ conversion, LOX production, exhaust, and retained cargo must be mass-balanced.

#### HLT Mk3 — Titan hydrocarbons and N₂

- HLT Mk3 is developed for the later Titan harvesting program, after Luna is established and operating.
- **Early Sol stage:** Titan harvesting initially supports Luna before Mars orbital depots and the core cycler loop are operational. Initial deployments establish the Titan-side harvesting infrastructure and validate delivery to Luna's receiving, mixed-volatile storage, and separation facilities.
- **Mature Sol stage:** Once Mars orbital depots and the core cycler loop are operational, the Saturn/Titan buildout expands in a manner similar to the Venus industrial buildout: establish local infrastructure first, then scale to multiple persistent harvesters operating as a planetary-system supply capability. Cyclers carry harvested gases from the Saturn/Titan system to Mars orbital depots.
- Its resource interest includes hydrocarbons and N₂. Use the actual captured atmospheric composition and retained constituent masses; do not assume a fixed methane-only cargo or a guaranteed nitrogen fraction.
- Downstream separation, processing, storage, and destination use of the hydrocarbon mixture must be determined from the actual cargo and available equipment. No specific Titan-derived fuel recipe is established here.
- Do not hardcode Luna as the permanent Titan cargo destination; the receiving point changes with the Sol logistics stage.

#### Concurrency and logistics

Venus Mk2 and Titan Mk3 are separate later vehicle programs. Their work may overlap with ongoing Luna production, lava-tube development, transport, and depot construction when actual dependencies and available resources permit. Their existence does not delay or gate the first human mission.

The fixed strategic orbital milestones remain L1 Depot first, an identical near-LEO Depot second, and L1 shipyards third. The exact mission dates, harvest rates, payloads, storage capacities, and economics remain open for code- and data-grounded analysis.

## 2. Surface ISRU: Extraction, Buffering, and Separation

The older lunar ISRU references describe a useful functional chain:

1. Harvest surface regolith and deliver it to suitable extraction equipment.
2. Extract mixed volatile streams and retain the solid byproducts for downstream use.
3. Route captured gas into intermediate buffer storage.
4. Feed buffered gas to separation and any compatible liquefaction or conditioning equipment.
5. Route separated products to appropriate storage and consumers.
6. Reuse depleted or processed regolith as construction/fabrication feedstock where the material is suitable.

The current [ISRU Fabrication Chain](isru_fabrication_chain.md) establishes the broader design intent that TEU and PVE are modular building blocks, not one mandatory hard-coded sequence. It also records an unresolved discrepancy between the TEU/PVE design descriptions, unit operational data, blueprint descriptions, and service/optimizer ordering. This page does not resolve that discrepancy.

### Buffer storage

An intermediate gas buffer decouples extraction timing from downstream separation and storage. This can help manage variable production, equipment duty cycles, and downstream capacity. The older lunar flow proposes an inflatable pressure tank for mixed-gas buffering and cryogenic tanks for separated products.

The exact tank types, pressure limits, capacities, thermal behavior, transfer rates, and control rules remain subject to the relevant unit and structure definitions. Do not treat the older reference's example tank inventory or assumed gas composition as a current blueprint specification.

**Current gas-accounting source boundary — source-verified (2026-12-19):** Bulk gas feedstock and mining byproducts are represented as `Item` records in `settlement.inventory` with `material_type: :gas`. `StructurePressurizationService.source_gases_from_depot_tanks` (legacy method name) aggregates those inventory items; `ByproductManufacturingService` adds extracted gas byproducts to the same inventory. After pressurization, the service also writes the resulting local gas mixture to the target structure's `operational_data['gas_storage']`. Keep these two layers distinct: settlement inventory is the bulk transferable supply; the structure's `gas_storage` is the current local pressurization/atmosphere state. The old pressurization task's blanket statement that no gas quantities belong in structure operational data is broader than the current code behavior.

### Solid byproduct reuse

The older lunar flow identifies depleted or oxide-rich regolith as a potential feedstock for printed shells, beams, panels, construction fill, and other structural products. This is consistent with the current ISRU design direction that depleted regolith is a useful material stream rather than automatically waste. Actual acceptance depends on composition, processing, and the target fabrication blueprint.

### PSR water-ice mining and water-derived hydrogen supply (OWNER-CONFIRMED DIRECTION — 2026-12-04)

PSR ice mining begins with the first human mission to Luna. It is not a robotic precursor activity and is not deferred until after a Venus return. The first crew mission must include the mining equipment and supporting systems needed to begin extraction on arrival. Precursor missions can deliver and commission enabling infrastructure such as power, access, communications, landing/handling equipment, storage, and construction capability.

The extracted water is processed and electrolyzed to provide the planned H₂ and O₂ supply. This water-derived H₂ is the basis for later lunar hydrolox production and for Sabatier methane synthesis after Venus CO₂ deliveries from HLT Mk2 become available. Local oxygen from regolith/oxide processing remains a separate complementary pathway; do not merge the two sources or double-count their outputs.

The mission and implementation review must establish:
- PSR site access, mining equipment, power, thermal conditions, transport from the mining site, and safe handling.
- Water extraction, purification/processing, electrolysis, gas conditioning, and H₂/O₂ storage.
- Cryogenic liquefaction, insulation, boil-off/loss management, transfer, and reserve capacity for hydrolox.
- The actual water, hydrogen, and oxygen mass balances, including water consumption and recycling.
- Which equipment must be imported and which supporting structures or components can be manufactured from local lunar materials.

The older proposal to defer PSR mining until after a Venus harvester return is superseded. Exact production rates, equipment counts, reserve targets, and commissioning schedules remain open until verified against current blueprints, operational data, materials, and code.

## 3. Planetary Umbilical Hub: Routing Concept

The current Ruby model represents the Planetary Umbilical Hub as a deployable **unit**, `Units::PlanetaryUmbilicalHub < Units::BaseUnit`, not as a `Structures::*` building. `Resource::Transfer` finds it through `settlement.units.where(type: 'Units::PlanetaryUmbilicalHub')`. The unit tracks active craft connections in `operational_data['umbilical_connections']`; `Resource::Transfer.establish_umbilical_link` writes a shared connection ID to both the craft and hub, and `umbilical_link_active?` verifies that both records agree before continuous craft-to-settlement resource transfer. This supports the owner's surface-hub concept: a settlement may deploy a shared connection unit so landed craft and surface operations can exchange resources without every craft needing a direct connection to every unit.

**Scope boundary:** the inspected implementation establishes craft/hub connection tracking and resource-transfer gating. It does not demonstrate a general routed network for all surface power, gas, and data/control traffic, nor routing arbitration among arbitrary surface units. Keep the hub's shared resource-transfer role distinct from each craft/unit's blueprint-defined physical ports and from any future generalized power/data bus.


**Current source/data check (2026-12-19):** `Units::PlanetaryUmbilicalHub` and the `Resource::Transfer` unit lookup are present in the current source. However, the task's claimed blueprint and operational-data files at `data/json-data/blueprints/units/infrastructure/planetary_umbilical_hub_bp.json` and `data/json-data/operational_data/units/infrastructure/planetary_umbilical_hub_data.json` are absent at those paths in the inspected GitHub main snapshot. The model's existence therefore does not prove a complete JSON-driven mission-deployment path or a configured power-grid unit. The May 18 task's claim that the hub was fully implemented, documented, and operational is too broad; verify the active data path and operational configuration before relying on it in a mission manifest.

This is a useful architectural pattern to retain as design intent:

- The landed craft, surface power sources, harvesters, extraction units, separators, storage, and fabrication equipment need compatible connections.
- Power, gas/material transfer, and data/control are distinct routed services, even where they share a physical umbilical or hub.
- The network should support adding or replacing units without redesigning every direct connection.
- Existing gas-transfer mechanisms should be reused where suitable rather than creating a parallel transfer system.

**Implementation status is not established here.** Earlier implementation notes described a legacy port adapter and `connect_units` action, while `register_to_bus` and hub routing logic were not established. Those notes are not a current code audit. Verify current port, transfer, and task-execution code before describing bus registration as implemented or assigning a new task.

Open details include hub topology, port compatibility, routing arbitration, transfer-rate constraints, failure isolation, and how power/data routing relates to gas-transfer connections.

## 4. Remote Atmospheric-Gas Operations

Atmospheric harvesting craft collect the atmosphere they actually intake. They do not selectively scoop a target gas from the planetary atmosphere. The delivered stream therefore reflects the source atmosphere's current composition and may change as the planetary atmosphere changes.

For Luna operations, this means:

- Treat returned atmospheric material as a mixed-gas feedstock until it has been processed.
- Separate and store useful constituents locally according to actual composition, equipment capability, demand, and available storage.
- Track source, delivered quantity, composition, losses, and processing outputs so the AI Manager can forecast usable supply rather than treating all delivered mass as one finished product.
- Do not assume a skimmer can produce a gas that its equipment and source atmosphere cannot provide.
- Do not assume atmospheric harvesting is a substitute for the surface ISRU chain; the two supply paths provide different feedstocks and capabilities.

The current operational benchmark includes Venus atmospheric gas harvesting and its integration with Luna's fuel and supply loops as a design concept; for the initial test profile, Venus harvesting is deferred and full integration is a later scored option. Craft fuel requirements, payload configuration, turnaround, and return logistics must follow the current craft designs and mission requirements—not the older mission profile's simplified fuel-exchange assumptions.

### Docking, unloading, and turnaround

The older skimmer reference usefully identifies docking as an operational interface between a visiting craft and the settlement's gas-processing/storage network. A complete turnaround needs to account for:

- Craft arrival and safe docking/connection.
- Transfer of delivered material into available receiving capacity.
- Recording the actual delivered mixture and quantity.
- Processing and storage capacity at the receiving site.
- Craft inspection, repair, refueling, and readiness for its next launch opportunity.
- Departure timing and any cargo that cannot be offloaded before departure.

The exact transfer order and departure policy must be taken from the current craft and mission design. The old proposal's specific Titan/Venus pairings, fuel barter assumptions, and “empty all raw tanks before departure” rule are not adopted here.

## 5. AI Manager Operational Decisions

The AI Manager must manage the combined operation rather than optimize each machine or mission independently. Relevant decisions include:

- **Production planning:** choose viable extraction and processing configurations from surveyed resource availability, equipment capability, power, and maintenance state.
- **Buffer management:** compare expected production and delivery against available intermediate and product storage.
- **Processing priorities:** choose which gas streams to process and retain based on current composition, demand, equipment, and storage constraints.
- **Resupply:** forecast shortages early enough to account for procurement, launch windows, transit, and delivery delays.
- **Fuel continuity:** ensure craft and surface operations have the required propellants before committing to missions or transfers.
- **Financial constraints:** compare purchases and operating costs with actual USD income and cash on hand. A shortage cannot be solved by issuing an unaffordable purchase.
- **Survival priorities:** protect life support, critical maintenance, and continuity before discretionary expansion.
- **Recovery:** respond to equipment failure, delayed deliveries, reduced harvesting, and competing demands without relying on a fixed scripted sequence.

These decisions are part of the Luna Rake benchmark and the subsequent AI Manager evaluation. Candidate decisions and observed outcomes should become evidence for training and assessment; they must not be confused with proof that the AI Manager already performs them autonomously.

## 6. Luna-to-Orbit Dependency

Luna's industrial and orbital logistics buildout has a fixed major-milestone order:

1. **Earth–Moon L1 Depot:** first depot, built using Luna-produced bulk materials and propellant together with specialized/high-technology components imported from Earth.
2. **Near-LEO Depot:** second depot, built to an identical design to the L1 Depot and serving the Earth-side launch/refueling/staging role.
3. **L1 shipyards:** built after both depot milestones and supported by the established logistics network.

The L1 Depot is not followed immediately by shipyards; the identical near-LEO Depot is the second required milestone. This order does not require all contributing activities to run serially. Lunar production, lava-tube development, transport construction, depot component manufacture, Earth resupply, and other workstreams may proceed concurrently whenever their real dependencies permit.

The planned Luna-built transport uses hydrolox and mass-driver infrastructure to deliver Luna-produced materials toward L1. This reduces imported methane consumption for lunar bulk-material movement. The exact division of roles between mass drivers and hydrolox-powered vehicles, along with payload, throughput, receiving, storage, and turnaround, remains an engineering task. Do not assign this role to HLT Mk1.



## 7. Historical Claims Not Adopted as Current Requirements

The following historical proposals are not carried forward as settled design:

| Historical claim | Current treatment |
|---|---|
| TEU must always precede PVE, or PVE must always precede TEU | Unresolved. Current wiki explicitly records conflicting design, blueprint, operational-data, and service-order descriptions. |
| All lunar extraction occurs by day and gas separation only by night | Historical operating proposal. Not established as a universal schedule or current runtime rule. |
| Natural lunar cold provides a specified separation/liquefaction advantage | Plausible design consideration, but exact equipment behavior and thermal model remain open. |
| Six-month harvesting estimates and listed mass outputs | Not adopted. The old estimate contains assumptions and figures that have not been validated against current unit data and mass balance. |
| Titan gas delivery is the required early CH₄ source, with a fixed Titan/ Venus skimmer fuel barter | Superseded by current craft, mission, and fuel-loop decisions; do not use as a planning rule. |
| Luna's Sabatier loop and imported CO₂/H₂ necessarily eliminate CH₄ imports on a fixed progression | Not established by this harvest. Requires current chemistry, equipment, feedstock, and economic validation. |
| L1 shipyard immediately follows the L1 depot, with LEO depot as a later optional note | Does not represent the current locked bootstrap ordering. |
| GCC market transactions and standing contracts are the required initial Luna funding model | Not a substitute for the current Rake benchmark's explicit USD income, cash, expense, and purchasing constraints. GCC market design is documented separately and must not be conflated with this benchmark. |
| `register_to_bus` was implemented | Current implementation has not been established by this page; inspect the present source before making any claim. |

### Helium-3 recovery, early export, and strategic fusion-fuel supply — ESTABLISHED INTENT (owner, 2026-12-29)

Lunar helium-3 (He-3) recovery is part of the intended Luna industrial economy, not merely a speculative research lead. It has two connected roles:

**Technology-progression intent:** Early He-3 exports to Earth are expected to support Earth-based fusion research. That research should contribute to unlocking fusion technology in the game's research/technology progression. This makes the early export chain part of the progression bridge from Luna's initial industrial economy to later fusion capability. The precise research mechanics, delivery requirements, thresholds, and unlock stages remain OPEN; do not assign numerical gates or treat fusion as an early Luna construction prerequisite.

1. **Early export to Earth:** Luna is intended to recover He-3 from lunar regolith and export it to Earth as a high-value early resource. This export is an intentional source of revenue to help support the Luna economy as its industrial base develops.
2. **Strategic fusion-fuel supply:** He-3 is also intended to contribute to the longer-term fusion-fuel supply supporting advanced spacecraft, including the tug and cycler, and future fusion infrastructure where the selected fuel cycle is compatible.

The early export market and the later strategic fuel role are complementary stages of one resource strategy. Exporting He-3 early does not mean that all recovered material must always be sold to Earth. As fusion-powered craft and infrastructure become operational, Luna's production and logistics planning must account for qualified local reserves and contracted demand as well as export revenue.

The historical Luna resource concept identifies TEU processing of regolith as the recovery path. That establishes the intended source and broad process direction, but it does **not** verify present deposit data, TEU extraction behavior, concentration or recovery rates, isotope separation, fuel qualification, storage, packaging, or transport capability. Those are engineering and simulation gaps to resolve; do not invent yields, equipment specifications, purity grades, prices, or production schedules.

The intended supply chain to develop is: regolith resource availability and collection → He-3 recovery through the lunar ISRU process → concentration and isotope/fuel preparation as required by the selected fusion system → qualified storage and handling → allocation between Earth export and strategic spacecraft/facility demand. The detailed process and interfaces remain OPEN.

See [Fusion Power and Fuel Strategy](../infrastructure/fusion_power_and_fuel_strategy.md) for the system-wide distinction between fusion power generation, direct-fusion propulsion, craft energy requirements, and the unresolved fuel-cycle engineering.

## 8. Open Questions

- What is the current authoritative TEU/PVE processing order and how do the unit data, blueprints, optimizer, and production services reconcile?
- Which existing gas-transfer services and port abstractions should the hub use?
- What are the actual capacities, rates, pressures, and thermal requirements for buffers, separators, and product storage?
- Which operating constraints depend on local illumination, temperature, or power availability, and how are they represented in simulation?
- What are the current mission-specific gas payloads, onboard processing capabilities, fuel requirements, and turnaround rules for each atmospheric-harvesting craft?
- Which gases are needed by Luna's life-support, industrial, and fuel systems, and what local processing paths are actually supported?
- How should the AI Manager value delayed supply, inventory buffers, maintenance, and emergency procurement under the USD constraint?

---

**Source reconciliation:** Relevant Luna ISRU, gas-processing, precursor-industrialization and base-establishment material has been reconciled into this page and the linked active wiki pages. Current direction, implementation evidence and unresolved proposals are distinguished above. Frozen legacy files remain unchanged and are not active documentation dependencies.


## Owner-confirmed later harvesting timing and industrial economics (2026-12-04)

HLT Mk2 Venus harvesting arrives sometime after the Luna base is inhabited and PSR ice mining has begun. Luna buildup, robotic lava-tube development, manufacturing, and other operations continue in parallel; the arrival of Mk2 does not end or pause lunar development. Full-scale lunar methane production requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂ for the Sabatier reaction. The Mk2 launch timing remains OPEN — it is not gated on L1 Depot construction or depot completion. Depot fuel supply during construction logistics can use hydrolox-assisted transport: Luna-based transports planned on hydrolox while available, an availability choice that reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2.

The orbital milestones remain L1 Depot first, identical near-LEO Depot second, and L1 shipyards third. The depots and lunar methane production are intended to lower Earth-export and cislunar logistics costs. Earth exports continue to fill material/resource deficits at a cost while local and remote supply scale.

After both depots are operational and lunar methane production is ramping up, Luna's primary infrastructure focus shifts to L1 shipyard construction. Earth develops HLT Mk3 and multiple Titan remote harvesters in parallel. Titan is intended to provide cheaper additional N₂ and another hydrocarbon source for expanding Luna, the L1 shipyards, and new ships. Harvester count and throughput must be derived from projected demand; no deployment window is fixed.

After shipyard construction is complete, production focus shifts toward cyclers and tugs. Cyclers are reusable transportation vehicles, never permanent stations, but can deliver equipment and temporarily stage early operations (for example, near Phobos or Deimos during mining setup). Conventional tugs move smaller asteroids within a size limit that remains to be defined and cannot move Phobos or Deimos. Atlas is the much larger Moon Mover intended to move bodies beyond tug capability, with Phobos and Deimos as intended applications; Atlas remains under design.
