# Fusion Power and Fuel Strategy

> **Code Alignment Status:** `DESIGN INTENT`
> **Status:** ESTABLISHED STRATEGIC INTENT with OPEN engineering and implementation details
> **Owner confirmation:** 2026-12-29
> **Scope:** Lunar He-3 recovery and export, fusion-fuel allocation, and the strategic role of fusion across advanced spacecraft, settlements, stations, and probes. This page records design intent and future engineering questions; it does not define a reactor or propulsion-unit specification.

## Strategic role

Fusion is part of the intended advanced-spacecraft energy architecture. Advanced craft such as the **Tug and Cycler** are not intended to depend on solar power as their sole or primary energy source for their demanding long-duration and high-power roles. Fusion provides the strategic high-density energy path needed as spacecraft capability advances beyond what solar-dependent craft can support.

This does not mean solar has no role aboard spacecraft. Solar collection may remain useful as an auxiliary source, for suitable craft and operating environments, or for reducing onboard generation demand. It must not be treated as the sole energy basis for the advanced craft roles identified here.

The strategy has two linked foundations:

- **Energy technology:** develop fusion power and propulsion capabilities suitable for advanced spacecraft.
- **Fuel and resource economy:** recover lunar He-3, export it to Earth during early Luna industrialization, and develop the capability to retain and qualify supply for later fusion demand.

Fusion is a later strategic capability, not a prerequisite for the current Luna precursor build. The established early Luna surface-power allocation remains based on its assigned fission units and solar support; do not replace those near-term systems with an assumed fusion installation.

## Lunar He-3: early export and strategic fuel

**ESTABLISHED INTENT — owner, 2026-12-29**

Luna is intended to recover He-3 from lunar regolith and export it to Earth early in the settlement's industrial development. This is a high-value export intended to generate revenue and help support the Luna economy. He-3 is not merely a possible research commodity or a speculative future resource in the game design.

**Technology-progression intent:** The early Earth export is also intended to support and supply fusion research on Earth. That research should contribute to unlocking fusion technology through the game's research/technology progression. In other words, lunar He-3 exports are part of the economic and research bridge from early Luna industrialization to later fusion capability; they are not only a commodity sale and not merely a fuel stockpile for already-unlocked reactors.

The intended progression is that early lunar He-3 becomes available to Earth research organizations, supports fusion research, and helps advance the research path that unlocks fusion technology. The exact game mechanic remains OPEN: whether unlock progress depends on delivered He-3 quantities, export contracts/revenue, research projects funded by those exports, scientific milestones, or a combination must be designed later. Do not invent thresholds, amounts, dates, or a fixed number of research stages. This technology unlock is a later progression outcome, not a prerequisite for current Luna precursor or settlement construction.

The same resource has a longer-term strategic role as fusion-fuel supply for compatible advanced spacecraft, including the Tug and Cycler, and for future fusion infrastructure where appropriate. Early export and later strategic retention are complementary uses. The economy and logistics model must eventually balance Earth sales, local reserves, and demand from fusion-powered assets rather than assuming all recovered He-3 is permanently exported.

The historical Luna resource concept identifies regolith processing through the TEU as the intended recovery path. The source and strategic purpose are established; the detailed process is not yet validated. In particular, the wiki does not currently establish:

- Resource/deposit representation and accessible He-3 inventory in current StarSim data.
- Verified TEU extraction behavior, recovery efficiency, concentration, throughput, or energy demand.
- Separation, purification, isotope handling, and fuel-qualification requirements.
- Storage, containment, packaging, safety, and cargo-handling specifications.
- Production costs, export prices, demand curves, reserve policy, or shipment volumes.

The intended chain to design and verify is:

1. Identify and collect suitable lunar regolith feedstock.
2. Recover He-3 through the lunar ISRU process.
3. Concentrate and prepare the recovered material to the grade required by its buyer or selected fusion system.
4. Store and handle qualified material using appropriate facilities and procedures.
5. Allocate output between early Earth export, operating reserves, and later spacecraft/facility demand.
6. Move export cargo through the established Earth–Luna logistics system; develop later fuel-delivery routes for advanced craft as their operating architecture requires.

These are required capability stages, not a claim that each facility or process already exists. Do not invent yields, purity, unit specifications, prices, or production schedules.

## Fusion applications: keep power and propulsion distinct

Fusion appears in two related but different spacecraft roles. They share a potential fuel supply, but must not be collapsed into one generic unit or treated as interchangeable engineering designs.

### 1. Fusion power generation

A fusion reactor converts fusion energy into usable onboard power, such as electricity for spacecraft systems and compatible electrically powered equipment. This is the power-source role.

A reactor may support propulsion indirectly if it supplies energy to an electric or other powered thruster, but the reactor itself is not the thruster. The reactor's output, conversion system, thermal rejection, shielding/containment, maintenance, and interfaces require a dedicated design.

### 2. Direct-fusion propulsion

A direct-fusion drive uses fusion energy in the propulsion system to produce thrust. The active propulsion reference describes a deuterium/helium-3 fusion drive for advanced interplanetary travel, and the current Tug technology progression identifies a later Fusion Torch Drive / Continuous Fusion Drive path.

A direct-fusion drive is not simply a fusion reactor connected to an arbitrary engine. Its reaction system, exhaust/energy conversion, thrust, propellant or reaction-mass requirements, thermal behavior, and operating envelope must be designed as a propulsion system.

### 3. Reactor-powered propulsion

A craft may instead use a fusion reactor as its power source while a separate electric or other propulsion device produces thrust. This is a third architecture and must be evaluated independently from a direct-fusion drive.

The final Tug and Cycler configurations may use different combinations. Do not assume every advanced craft uses the same reactor, drive, fuel mixture, or propulsion layout.

## Advanced spacecraft direction

### Tug

The current Tug design records a qualitative technology progression:

- **Initial configuration:** nuclear reactor power with xenon for the associated propulsion configuration.
- **Advanced configuration:** fusion reactor with helium-3 fuel.
- **Ultimate configuration:** continuous fusion drive for sustained high-performance propulsion.

This progression is strategic design direction, not a finalized bill of materials or performance specification. The Tug page distinguishes power sources, propulsion devices, and reaction-mass inventories; retain those boundaries. Exact reactor/drive combinations, fuel-cycle details, output, thrust, efficiency, and upgrade gates remain OPEN.

### Cycler

The Cycler is also within the advanced-craft fusion-power strategy. Its long-duration transport role requires a robust, redundant power architecture and is not intended to depend on solar alone. Fusion is the intended high-density energy direction for advanced Cycler capability.

The Cycler's exact propulsion arrangement remains OPEN. Existing design direction allows multiple compatible engine types and potentially mixed configurations, but does not establish that a Fusion Torch Drive is the selected Cycler engine. Separate the Cycler's power-generation requirement from its still-undecided propulsion selection.

### Other advanced craft

The same distinction applies to other future high-power or long-duration spacecraft. Fusion may be selected where the mission's power and propulsion demands justify it, but this page does not mandate a fusion installation on every spacecraft or settle the technology tree for every future craft family.

## Relationship to settlement power

The advanced-spacecraft fusion strategy must not be confused with the current settlement power baseline.

- Luna's current precursor power plan uses the owner-assigned fission units and solar support. Fusion is not a hidden replacement for those deliveries.
- Surface fusion power plants are a separate future design question. A spacecraft reactor or fusion drive reference does not specify a stationary settlement plant.
- Mars early development must be assessed using generation, storage, and backup systems actually available at that stage. The existence of a lunar He-3 export industry does not by itself establish a Mars He-3 delivery route or a Mars fusion installation.
- Any future stationary fusion system must separately establish fuel supply, plant design, conversion equipment, thermal rejection, maintenance, specialist components, and operating support.

See [Power Options](power_options.md) for the settlement and homestead power progression, [Propulsion Classes and Heavy-Tug Economy](propulsion_and_heavy_tug_economy.md) for spacecraft propulsion roles, and [Lunar ISRU and Remote Gas Operations](../technical/lunar_isru_and_remote_gas_operations.md) for the Luna resource and export context.

## Future fusion reactor families and application sizing

Fusion is a strategic technology direction, but it should not be represented by one universal reactor unit copied unchanged into every asset. Future design work must consider different reactor classes and supporting systems for the power, mass, volume, thermal, shielding, reliability, and service constraints of each application:

- **Settlements:** stationary plants with substantial balance-of-plant equipment, fuel handling, conversion, heat rejection, maintenance access, and potentially grid-scale redundancy.
- **Spacecraft:** mass- and volume-constrained systems with strict limits on shielding, heat rejection, maintenance, lifetime, startup, and refueling; requirements will differ by craft mission and duration.
- **Wormhole stations and other orbital infrastructure:** high-demand fixed or semi-fixed installations whose reactor capacity, redundancy, and serviceability must be assessed against station loads and the separate Exotic Matter / field-control systems.
- **Probes and small autonomous assets:** compact, highly autonomous power systems with different lifetime, reliability, thermal rejection, and maintenance constraints. A small fusion power unit is a proposal to investigate, not an assumed scaled-down version of a settlement reactor.

These are application categories for a future comparison, not approved reactor sizes, power levels, or a commitment that every category will use fusion. A shared technology family may be possible, but do not assume that one reactor design can simply be scaled up or down without changes to confinement, fuel handling, shielding, conversion, thermal management, and maintenance architecture.

### Draft equipment evidence — proposals, not validated specifications

Current draft data already expresses fusion as a planned power technology in several contexts:

- The `nuclear_reactor_fusion` unit blueprint proposes a magnetic-confinement D-T reactor. Its fuel cycle, materials, dimensions, manufacturing requirements, cost, and other specifications remain draft and may change.
- Natural Wormhole Anchor and Artificial Wormhole Station operational profiles include proposed fusion reactor fits. Their reactor counts and station configurations are not validated requirements.
- The EM Detection Probe operational profile proposes a `fusion_power_unit`. This does not establish a validated compact reactor design or prove that its fuel cycle is compatible with lunar He-3.

These records are evidence of planned fusion applications, not evidence that the listed units are implemented, operational, or engineering-validated. In particular, the D-T fuel designation in the current reactor blueprint is a draft proposal, not a settled exclusion of He-3.

### Fuel-cycle options for later scientific and engineering review

The future study should compare fuel cycles on their actual scientific and engineering merits rather than selecting one solely from an early blueprint:

- **Deuterium–tritium (D-T):** the most developed near-term fusion fuel cycle and generally the most accessible reaction of the principal candidates. Its high-energy neutron output creates substantial materials, shielding, activation, and tritium-breeding / supply challenges. The current reactor blueprint proposes D-T, but does not establish a complete breeding blanket or tritium fuel cycle.
- **Deuterium–helium-3 (D-He3):** directly relevant to the lunar He-3 strategy. It produces most primary reaction energy in charged particles and has lower primary neutron production than D-T, but requires more demanding plasma conditions. Deuterium–deuterium side reactions still produce neutrons and tritium; it should not be described as completely aneutronic.
- **Other candidates:** deuterium–deuterium and proton–boron-11 may be included in a broader technology survey where useful, while clearly recording their respective reaction-rate, temperature, fuel-supply, radiation, and energy-conversion challenges.

No fuel cycle is selected for every application by this page. A settlement plant, spacecraft power reactor, direct-fusion propulsion system, station reactor, and probe power unit may have different requirements and may not share one fuel choice.

### Keep power generation, propulsion, and Exotic Matter separate

A fusion reactor supplies energy. A direct-fusion drive is a propulsion system that uses fusion reactions or their products to generate thrust. A reactor that powers an electric thruster is a third architecture. These must be evaluated separately.

Exotic Matter (EM) is a distinct game resource produced by natural wormholes and consumed by artificial wormhole and portal technologies. It is not electromagnetic energy and is not a fusion fuel. Fusion power and magnetic containment may support keeping an opened rift stable, while Exotic Matter is used in the opening process as established in the portal design. Do not conflate those resource and power roles.

## Open engineering and implementation work

The following are deliberately unresolved:

- He-3 resource/deposit data, regolith availability, and StarSim/TerraSim representation.
- TEU extraction process, mass balance, concentration, recovery efficiency, and operating power.
- Isotope separation and qualification for specific fusion systems.
- Deuterium source, procurement, handling, and compatibility with the selected He-3 fusion cycle.
- Fuel storage, containment, transport packaging, and cargo safety.
- Early Earth export volumes, market demand, pricing, logistics costs, and the transition to strategic reserves.
- Fusion reactor architecture, fuel cycle, power output, conversion efficiency, waste heat, shielding/containment, maintenance, and service life.
- Application-specific fusion reactor family and sizing study across settlements, spacecraft, wormhole/orbital stations, and probes; compare whether a shared reactor family or distinct designs are justified by real science and each application's constraints.
- Comparative assessment of D-T, D-He3, and other relevant candidate fuel cycles, including fuel availability, plasma conditions, neutron production, tritium breeding, materials damage, shielding, energy conversion, thermal rejection, and compatibility with lunar He-3 supply.
- Determine how draft reactor and power-unit proposals map to future validated designs; do not treat current unit identifiers, counts, or configurations as approved specifications.
- Direct-fusion drive and Fusion Torch / Continuous Fusion Drive architecture, thrust, efficiency, reaction products, and propellant/reaction-mass requirements.
- Reactor-powered electric propulsion versus direct-fusion propulsion for each craft family.
- Tug and Cycler power redundancy, solar auxiliary role, fuel endurance, refueling interfaces, and maintenance support.
- Technology-tree research, manufacturing prerequisites, specialist supply chains, and commissioning gates.
- He-3 export-to-Earth research progression: define how lunar deliveries support Earth fusion research and how completed research unlocks fusion technology in the technology tree; exact mechanics and thresholds remain OPEN.

No values or equipment specifications should be added until supported by the relevant resource data, blueprints, operational data, engineering analysis, and owner decisions.
