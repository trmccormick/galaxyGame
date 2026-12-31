# Sol System Reference

> **Wiki section:** Astronomy · **Status:** DIRECTION  
> *Last Updated:* 2026-11-29  
> *Related:* [Celestial Systems Template](celestial_systems.md), [Natural Wormholes & EM](../technical/natural_wormholes_and_em.md), [Artificial Magnetosphere](../infrastructure/artificial_magnetosphere.md), [Venus–Mars Ballistic Corridor](../technical/venus_mars_ballistic_corridor.md)

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-11  
> *Audit Summary:* Corrected Venus methane production claim (Venus provides CO₂ feedstock; CH₄ synthesized on Luna via Sabatier). Updated 2026-12-04 vehicle roles: HLT Mk1 supports Luna precursor missions; HLT Mk2 is the later Venus harvesting rework; HLT Mk3 is the later Titan program. Conventional tugs move smaller asteroids but not Phobos/Deimos; Atlas is the larger Moon Mover and remains under design. Fixed three broken wiki links to resolve to docs/ paths.

This page is a concrete reference for the **Sol system** as it exists in Galaxy Game — bodies, roles, infrastructure milestones, and wormhole context. It is **not** the procedural template (that lives on [Celestial Systems Template](celestial_systems.md)); use that page to create per-system docs for procedurally generated systems.

All content is **DIRECTION** or **OPEN** unless marked otherwise. No quantitative orbital elements, masses, resource quantities, or station counts are invented here.

### Completeness and StarSim boundary

Sol is the only fixed, manually authored system baseline, but this reference and the underlying JSON fixtures are not an exhaustive inventory of the real or simulated Sol system. Not every object or property is known or represented. StarSim may add or generate further objects/details in Sol, and survey missions help bring additional discoveries and detail into the system over time. Keep the authored Sol baseline and its preservation importance distinct from a claim that its object catalog is complete. The broader, evolving model of incomplete starting information, StarSim completion, and survey-driven discovery is documented in [System Blueprints & Procedural Generation](system_blueprints.md).

## System Identity

| Field | Value |
|---|---|
| **System Name** | Sol |
| **Generation Path** | Predefined (harvested from `sol-complete.json` / `sol.json`) |
| **Naming Status** | `settlement_named` (originally `scientific_catalog`; renamed via `NameGeneratorService#generate_star_proper_name`) |
| **Galaxy** | Milky Way / MILKY-WAY |

---

## Star

| Field | Value |
|---|---|
| **Identifier** | STAR-SOL-01 |
| **Spectral Type** | G2V |
| **Life Stage** | main_sequence |
| **Habitable Zone (r_ecosphere)** | OPEN — not stated in harvested sources |

The Sol star is the host for all playable bodies. Its G2V classification and ~4.6 Gyr age are consistent with standard stellar astrophysics references used by terrain generation (see `AUTOMATIC_TERRAIN_GENERATOR.md` for Sol-world data sourcing).

---

## Major Bodies and Their Roles

### Earth

| Attribute | Value |
|---|---|
| **Type** | Terrestrial planet |
| **Role in logistics loop** | R&D nucleus, precision hardware manufacturing, early orbital assembly; high-value exports only (avionics, quantum microelectronics, reactor control units); source settlement is Cape Canaveral Spaceport (owned by AstroLift) |
| **Constraints** | Deep-well launch penalties phase out heavy raw material exports during Phase 1; Earth trade uses USD; shipping cost is real |
| **Key infrastructure** | LEO depot, Earth L1 fuel depots, Earth L1 shipyard (planned, not implemented as of last audit) |

Earth's gravity well creates the primary launch bottleneck. Early outbound craft cannot carry Earth-ascent fuel overhead efficiently. The current owner-confirmed bootstrap order is Luna foothold → L1 Depot → second depot near LEO → main station / shipyard infrastructure; orbital depots reduce the launch and staging burden before deep-space expansion.

### Luna (Moon)

| Attribute | Value |
|---|---|
| **Type** | Natural satellite of Earth |
| **Role in logistics loop** | Primary ISRU hub: structural silicates, metals, PSR water ice; early manufacturing and refining; later Venus-Luna methane-production partner |
| **Key assets** | Permanently Shadowed Regions (PSRs) with water ice; regolith oxygen production; lava tube habitat sites |
| **Deficits** | Limited local carbon and nitrogen; early N₂ and CH₄ are imported from Earth. Later Venus Mk2 harvesting supplies CO₂ and some supplemental N₂; Titan Mk3 later supplies hydrocarbons and N₂ |

Luna is the first foothold location. Robotic precursor missions prepare a human-habitable base using Earth-imported initial N₂ and CH₄. PSR ice mining begins with the first human mission and supplies water for H₂/O₂ production. Later HLT Mk2 Venus harvesting delivers CO₂ for Sabatier methane production using PSR-derived H₂ and some supplemental N₂; later HLT Mk3 Titan harvesting delivers hydrocarbons and N₂. These later harvesting programs do not gate the first crew.

### Venus

| Attribute | Value |
|---|---|
| **Type** | Terrestrial planet |
| **Role in logistics loop** | Atmospheric-gas and materials industrial powerhouse: major CO₂/N₂ feedstocks, O₂ and CO processing, trace-gas recovery, CNT/solid-carbon manufacture, and imported-asteroid conversion |
| **Key infrastructure** | Cloud cities / high-altitude aerostat platforms; orbital stations and industrial facilities; atmospheric harvesting and separation plants; thermal/chemical processing; CNT/solid-carbon manufacture; imported-asteroid conversion and mass-driver logistics |
| **Terraforming options** | Option A (Terraforming Reserve): managed N₂ exports against 1-bar buffer; Option B (Pure Industrial Powerhouse): uncapped N₂ and CO₂ skimming |

Venus is the system's industrial powerhouse because of its location and planetary makeup, not because routine surface access is practical. Its atmosphere is dominated by CO₂ (~96%) and N₂ (~3.5%), but these major constituents are not the complete resource inventory: trace atmospheric species may also be recoverable and useful when their abundance, separation requirements, processing pathways, and market value justify extraction. Candidate trace resources should be assessed from the modeled atmospheric composition rather than assumed to be present at useful quantities. Atmospheric operations are supported by cloud cities / high-altitude platforms and an expandable orbital industrial network. Imported asteroids provide additional solid feedstock for conversion; the initial two stations are a starting foothold, not the final facility count. The Venus-Luna chemical feedback loop closes early-game fuel production. Later, the Venus→Mars brute-force terraforming pipeline can deliver engineered gas-pods via mass drivers across the ballistic corridor.

### Mars

| Attribute | Value |
|---|---|
| **Type** | Terrestrial planet |
| **Role in logistics loop** | Early settlement and orbital-access destination; longer-term candidate for outer-system staging, resource aggregation, and inward distribution as logistics networks mature |
| **Key infrastructure** | Mars-orbit transfer and depot infrastructure as developed; independently selected Phobos/Deimos and surface operations; Mars–Sun L1 artificial magnetosphere as a later atmospheric-retention capability |
| **Surface operations** | Mars settlement can begin before artificial-wormhole capability. Surface and moon operations develop according to Mars-specific survey results, mission objectives, transport capacity, and available infrastructure |

One optional, owner-preferred long-term Mars path is for the actual Sol planet to become the industrial and logistics hub connecting the outer Solar System with the inner system. This is separate from [Scenario: Super-Mars](scenario_super_mars.md), a hypothetical moonless Mars-like world used as an AI Manager test bench; that scenario is not a Sol Mars development proposal. In that vision Mars aggregates outer-system resources and production, processes and manufactures goods, and distributes useful materials and services toward inner-system markets while also receiving inner-system equipment and trade. This is a preferred development option, not a guaranteed or mandatory AI Manager outcome. The retained [Mars Settlement Development Path](../engineering/mars_settlement_development_path.md) documents the broader vision; its Phobos/Deimos strategy is under reconsideration. Early Mars development uses the transport and construction capabilities actually available at the time and does not depend on full-scale artificial wormholes.

### Main Belt (Ceres / Asteroid Belt)

| Attribute | Value |
|---|---|
| **Type** | Asteroid belt between Mars and Jupiter |
| **Role in logistics loop** | Raw material extraction: Ceres for water-ice and hydration-salts; 16 Psyche for nickel-iron ore; broader belt for structural materials |
| **Key infrastructure** | Belt capture barges; heavy tug operations (Phase 4); asteroid relocation tugs |

The Main Belt is the system's raw material source. Heavy tugs manufactured at L1 deploy to the belt for asteroid capture and relocation within their class capabilities; conventional tugs can move suitable smaller asteroids up to a size limit still to be defined, including potential feedstock for Venus orbital construction, but cannot relocate Phobos or Deimos. Atlas is the much larger Moon Mover intended to move bodies beyond tug capability, with Phobos and Deimos as intended applications. Atlas remains under design; its final architecture and performance are open.

### Titan (moon of Saturn)

| Attribute | Value |
|---|---|
| **Type** | Natural satellite of Saturn |
| **System status** | Established Sol-system celestial object |
| **Additional role and physical details** | Refer to the relevant Saturn/Titan operational and source data; do not infer unrecorded orbital or physical values here |

Titan is part of the Sol system's established celestial-object set. Its inclusion here records the game-world fact; the breadth and selection of JSON fixtures used by the separate UI prototype are documented in that project's wiki.

### Jupiter

| Attribute | Value |
|---|---|
| **Type** | Gas giant |
| **Role in system stability** | Natural counterbalance for Sol-side wormhole mouth stability; Jupiter-class mass on a natural wormhole mouth dampens volatility and reduces uncontrolled EM ejection |
| **Role in logistics** | Outer-system transit destination (via Mars cycler hub); not a direct inner-system stop |

Jupiter's massive gravity well provides a critical stabilizing function for the Sol system's natural wormhole infrastructure. Without a Jupiter-class counterbalance, wormhole mouths would be inherently more unstable — analogous to the Eden-side volatility observed before the Snap.

---

## Natural Wormhole Mouth in Sol

**ESTABLISHED SCENARIO INTENT — 2026-11-13**

Sol has a natural wormhole mouth associated with the historical Eden connection at the Jupiter–Sun L3 point, 180° opposite Jupiter. Jupiter's mass provides a substantial gravitational counterbalance, making the Sol mouth comparatively more stable than the historical Eden-side mouth. This is relative stability, not permanent or absolute stability: natural EM ejection and mass-throughput behavior still apply.

The Eden-side mouth was less stable and snapped before EM stabilization technology was developed. The later capture-and-return stabilization technology grew from the lessons of that event.

For the current human-expansion gameplay scenario, Sol's natural wormhole remains present and does not shift or snap. The narrative is also currently planned around its continued existence. This is a current scenario treatment, not a hard-coded permanent rule for all future scenarios.

Sol's natural wormhole produces some excess EM in local space even while comparatively more stable. Greater mass pushed through a natural wormhole contributes to greater EM ejection. Mature EM stabilization captures ejected EM and directs it back toward the wormhole to restore mass-limit capacity and improve relative stability.

> **Cross-link:** For natural wormhole behavior, relative stability, mass limits, EM harvesting/stabilization, shifting/snapping, and Hammer Protocol, see [Natural Wormholes & EM](../technical/natural_wormholes_and_em.md).
> **Cross-link:** For AWS network topology and artificial pairing, see [Portals & AWS](../technical/portals_and_aws.md).

## Sol AWS placement study

**DIRECTION / OPEN — 2026-11-13**

Jupiter is already associated with the natural Sol wormhole and is not counted as an available AWS placement candidate in the current planning discussion. Saturn, Uranus, and Neptune are the three major outer-planet candidates currently under consideration. The planned Sol–Eden AWS connection is most likely associated with a location opposite Saturn, but this is not a finalized placement.

Other possible configurations include an outer-system AWS pair whose members balance one another. Do not assume one AWS per giant planet or lock a placement before evaluating the system.

Placement must consider several competing constraints:
- gravitational influence and counterbalance geometry;
- wormhole/EM stabilization requirements;
- orbital motion and whether a configuration remains useful over time;
- ship travel time, transfer opportunities, fuel, construction and maintenance logistics;
- the desire to keep AWS infrastructure outside the inner system/habitable zone rather than placing it among inner terrestrial planets.

Farther-out placement can increase ship travel and resupply times; actual travel depends on orbital positions, trajectories, propulsion, and launch windows, not distance alone. The natural wormhole itself is the source of the gravitational disturbance that requires counterbalance. The physical mass of an AWS station is not the source of counterbalance: opening an artificial wormhole at an appropriately opposing location creates an artificial gravitational anchor through the artificial rift itself. Jupiter remains an example of natural counterbalance supplied by a massive body; an appropriately placed artificial rift is the corresponding artificial mechanism. WS and AWS are stations that house and operate their respective technologies—natural-wormhole stabilization/EM recovery for a WS, and artificial-wormhole opening/maintenance for an AWS—not gravitational anchors in their own right.

Planet Nine is hypothetical and is not part of the current Sol placement baseline. Other moons or small bodies may be evaluated later, but no additional anchor is established here.

No exact orbital position, AWS count, pairing, gravity calculation, or final Sol network topology is approved. StarSim and AI Manager should eventually be able to evaluate candidate configurations rather than rely on a hard-coded one-station-per-planet rule.

---

## Key Early / Pre-Player Infrastructure Assets

### Artificial Magnetosphere (Mars L1)

The artificial magnetosphere is the primary long-term solution for retaining a rebuilt Martian atmosphere against solar-wind stripping. Without it, continuous bulk injection of volatiles remains a permanent utility cost ("leaky bucket").

- **Position:** Mars–Sun L1 (approximately 1 million miles ahead of Mars)
- **Core hardware:** Superconducting magnet coils, nuclear/fusion power cores, heavy structural alloys
- **Material sourcing:** Superconducting material mined from Ceres/Belt, delivered to Mars L1 depot for assembly
- **Historical shield tiers:** Legacy Tier 1/2/3 retention claims are unverified; the “EM-Core” mechanism and wormhole-stabilized tier remain unresolved. Exotic Matter is not part of the current magnetosphere power design; historical EM-as-energy proposals remain preserved as explored options, with no validated mechanism.
- **Prerequisite relationship:** High-throughput atmospheric injection requires the magnetosphere to be active before gas injection begins

The historical tier labels are retained for reference only, not as an approved progression or implementation plan. See **[Artificial Magnetosphere](../infrastructure/artificial_magnetosphere.md)** for the current treatment and open questions.

### Venus–Mars Ballistic Corridor (Brute-Force Loop)

The brute-force terraforming loop delivers engineered gas-pods from Venusian processing infrastructure into the Martian atmosphere:

1. Venusian CO₂ cracking at high-altitude aerostat stations
2. CNT shell manufacturing from processed carbon
3. Mass driver launch of frozen O₂/N₂ pods on alignment windows
4. Engineered Martian reentry dispersion (CNT shells ablate at target altitude)

The corridor is gated behind cycler operations: real terraforming programs do not begin until sustained logistics (Mars–Saturn/Titan cycler) are established.

> **Cross-link:** For full ballistic corridor mechanics including pod specifications, launch architecture, and reentry dispersion, see **[Venus–Mars Ballistic Corridor](../technical/venus_mars_ballistic_corridor.md)**.

### Pre-Player Era Logistics Pipeline

The Sol bootstrap has a required dependency order, while expansion beyond that foundation is option-driven:

1. **Required bootstrap:** establish the Luna foothold and industrial capability; use Luna bulk output and Earth-sourced specialized imports to establish the L1 Depot.
2. **Required bootstrap:** establish the second depot near LEO, then the main station / shipyard infrastructure and supporting fleet capacity.
3. **Mars access and development:** evaluate Mars-orbit, Phobos/Deimos, and surface options according to survey results, technology, craft capability, fuel, and logistics. No fixed moon-conversion or Mars settlement sequence is required.
4. **Belt expansion:** evaluate belt extraction, capture, relocation, and cycler-network options as technology and industrial capacity permit. These are strategic expansion choices, not an automatic next phase.

Only the Luna → L1 Depot → near-LEO Depot → main station / shipyard order is the established Sol bootstrap dependency. Later Mars and Belt development paths remain selectable and may overlap, be deferred, or be pursued in a different order.

> **Cross-link:** For the option set and autonomous trade-corridor design intent, see [Pre-Player Era Logistics Pipeline](../infrastructure/pre_player_era_logistics_pipeline.md) and [Station Construction Options](../engineering/station_construction_options.md).

## Corporate / Institutional Actors in Sol

| Entity | Role |
|---|---|
| **Lunar Development Corporation (LDC)** | Manages initial lunar settlements |
| **AstroLift** | Primary early logistics corporation; operates orbital logistics including LEO depots, cyclers, and tugs |
| **Venus Development Corporation (VDC)** | Cloud cities, Venus atmospheric harvesting operations |
| **Wormhole Transit Consortium (WTC)** | Develops artificial wormhole technology and manages the inter-system artificial-wormhole network; detailed governance, ownership, and operating rules remain OPEN |
| **Saturn/Titan Administration (SDC/TDC)** | Saturn system administration, Titan mining colony operations |

---

## Player Entry Prerequisites

**ESTABLISHED DESIGN INTENT — owner, 2026-11-14**

Players enter only after the artificial Sol–Eden wormhole connection has been opened to the already-established Eden settlements and the required inter-system wormhole network and miniaturized intra-system portal technology are established for use. The universe already has markets, routes, and a frontier. Player entry is later than the Snap and the post-Snap research that develops this technology.

- **Spawn:** At an active player-accessible foothold base; exact selection rules remain OPEN
- **First loop:** Tutorial mode teaches basics at that location
- **Available systems:** Markets, cycler routes, and the Eden frontier for survey, salvage, logistics, and claims

The exact calendar date and detailed readiness criteria remain OPEN; the infrastructure prerequisites above are established.

---

## Orbital geometry and time-dependent positions

**ESTABLISHED DIRECTION — 2026-11-24; quantitative data and implementation remain OPEN**

Sol is the fixed real-system baseline and should ultimately have physically meaningful orbital geometry populated from authoritative astronomical sources. Do not use illustrative map positions, display spacing, or schematic rings as substitutes for orbital elements or ephemerides. Each sourced data set must identify its epoch, reference frame, units, central body, and provenance; uncertainty and missing information must remain explicit.

The same orbital-data model and calculation/rendering path must support procedurally generated systems. Their orbital architectures should be generated coherently using scientifically informed real-world examples and observed system characteristics, with procedural provenance clearly distinguished from observed or derived data. The model must support both star-centered planetary orbits and parent-centered moon orbits.

Orbital positions must evolve with game time. The appropriate element/ephemeris representation, epoch handling, coordinate conventions, approximation limits, perturbation treatment, and authoritative simulation interface remain OPEN and require research and validation. The UI should visualize authoritative game orbital data; it must not establish a competing orbital model.

## Open Questions

- Exact sourced orbital elements/ephemerides, epochs, reference frames, and validated time-propagation approach for all modeled bodies
- Star mass, radius, luminosity, temperature values
- Habitable zone boundaries in AU
- Precise post-reconnection state of Eden (Ghost / Remnant / Expanding bands are possible outcomes)
- Exact EM yield curve and units
- Stabilization-satellite and feed-back rates
- Whether brinkmanship farming (pushing a mouth toward instability to farm ejection spikes) is encouraged, neutral, or discouraged by institutional policy
- Ownership and licensing of EM taps on regulated mouths
- How much residual pre-Snap EM remains harvestable in Eden after reconnection
- The modeled mass-throughput/stabilization conditions that produce the emergent Eden-side Snap; it is not a controlled or scheduled player-era event
- Buffer size (Saturation Limit) per station and satellite

---

## Relationship to Other Pages

| Page | Relationship |
|---|---|
| [Celestial Systems Template](celestial_systems.md) | Per-system documentation template; use this page as a concrete Sol example, not the procedural generator |
| [System Blueprints & Procedural Generation](system_blueprints.md) | StarSim procedural generation spec; Sol is predefined, not procedurally generated |
| [Scenario: Super Mars](scenario_super_mars.md) | Test-bench scenario using moonless planetary colonization patterns derived from Sol logistics |
| [Natural Wormholes & EM](../technical/natural_wormholes_and_em.md) | Full natural wormhole physics; Sol's mouth and the Snap event |
| [Artificial Magnetosphere](../infrastructure/artificial_magnetosphere.md) | Mars L1 shield architecture |
| [Venus–Mars Ballistic Corridor](../technical/venus_mars_ballistic_corridor.md) | Brute-force terraforming loop mechanics |
| [Portals & AWS](../technical/portals_and_aws.md) | Artificial wormhole stations and intra-system portal networks |
| [Pre-Player Era Logistics Pipeline](../infrastructure/pre_player_era_logistics_pipeline.md) | Deterministic expansion sequence |
| [Station Construction Pipeline](../infrastructure/pre_player_era_logistics_station_construction_pipeline.md) | Station construction vs. operational use |
| [Atmospheric Harvesting](../infrastructure/atmospheric_harvesting.md) | Venusian skimming and atmospheric engineering |
| [Terraforming Options](../infrastructure/terraforming_options.md) | Planetary-scale atmosphere modification options |

---

*This page is a living reference. Mark anything not clearly stated as OPEN. Do not invent orbital elements, masses, resource quantities, or station counts.*


## Game-start astronomical snapshot and missing-position fallback — ESTABLISHED INTENT (owner, 2026-11-24)

A new Sol game should initialize from the real Solar System state for the real-world date/time at which the universe is created. Use authoritative ephemerides for the Sun, planets, and moons wherever available, including the source epoch, coordinate frame, origin, units, and precision. The recorded game-start epoch is the baseline from which accelerated game time advances; live astronomical feeds do not continuously overwrite an active universe.

Where a valid current position is not available, use the best available orbital information rather than inventing unrelated coordinates:

- If the body's orbital elements and phase/epoch are known, calculate its position at the game-start epoch.
- If the orbit is known but its phase is unavailable, select a reproducible random mean anomaly and calculate a position on that orbit.
- If only orbital distance is known, use that distance to establish the orbital scale and an explicitly marked circular-orbit approximation unless better eccentricity/orientation data exists. Infer a period from the central mass where possible; do not invent a period when the required dynamics are unavailable.
- For a moon, use its distance and orbit around its parent planet, then transform the resulting relative position into the system coordinate frame. Do not treat a moon's distance from its planet as a distance from the Sun.
- If neither a valid ephemeris/coordinate nor sufficient orbital/parent information exists, leave the position unavailable.

Known Sol data always takes precedence over random initialization. Every derived or generated fallback records its method, source inputs, epoch, and random seed so the starting snapshot can be reproduced. The common StarSim policy and provenance requirements are defined in [StarSim architecture](../design/starsim_and_protection_classes.md).

This is initialization intent, not a claim that the current StarSim importer computes ephemerides or that runtime position advancement is implemented.


## Owner-confirmed Sol industrial and vehicle progression (2026-12-04)

The early human-exodus foundation is constrained: Luna habitation and industrial buildup, the L1 Depot, an identical near-LEO Depot, and then L1 shipyards. PSR mining begins with the first human mission. After habitation and the start of PSR mining, HLT Mk2 Venus harvesting arrives while Luna buildup continues; Mk2 launch timing remains OPEN and is not tied to L1 Depot construction. Full-scale lunar methane production requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂ for the Sabatier reaction. The depot network supports later refuelling and logistics; its complete construction is not a prerequisite for beginning Venus harvesting. A hydrolox-assisted construction path reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2. The depots and lunar methane production reduce Earth-export and cislunar logistics costs, while Earth exports continue to fill deficits at a cost.

After both depots are operational and methane production is ramping up, Luna's primary infrastructure focus shifts to L1 shipyards while Earth develops HLT Mk3 and multiple Titan remote harvesters in parallel. After the shipyards are complete, production focus shifts to cyclers and tugs. Cyclers are reusable transport, not permanent stations, but may temporarily stage early operations. Tugs move smaller asteroids within an open size limit; Atlas is the much larger Moon Mover intended for bodies beyond tug capability, including possible Phobos and Deimos repositioning. Atlas remains under design.


## Owner-confirmed Luna build baseline and concurrent execution — 2026-12-27

Luna's core construction program is **mostly fixed** and is the baseline for the early Sol industrial buildout. The established precursor/human-mission roles should not be reopened as a general design question whenever downstream infrastructure is discussed. Precursor 1 establishes the tank-farm and industrial foundation, including ISRU-supported protective shells around the tank farm. Precursor 2 establishes the lava-tube settlement setup and carries the third fission unit. The first human mission brings PSR ice-mining equipment; PSR mining begins with the crew, while robotic lava-tube construction continues.

The main 3D printer produces I-beams for the solar-panel support array and regolith-derived panels primarily for lava-tube construction. Its allocation between Precursor 1 and Precursor 2, together with the timing of the additional solar farm, remains subject to the active power audit. The audit must determine whether Precursor 1 actually needs the additional solar generation online; do not assume it does.

Two human-rated craft are expected to operate together at Luna for recurring crew rotations and resupply. The two precursor craft and methane tanker are reusable cargo vehicles that return to Earth, are serviced, and fly additional missions. LOX is produced locally; methane is initially delivered by tanker and later transitions toward local production.

PSR water provides the basis for local hydrogen and hydrolox production. Hydrolox transports and mass drivers support lunar material exports for the L1 Depot, the identical near-LEO Depot, and subsequent L1 shipyards. Depot construction can begin before local methane production is available. PSR mining, Venus atmospheric harvesting, methane-production development, lunar transport construction, and depot construction are concurrent programs wherever their actual prerequisites allow.

The strategic milestone order is **L1 Depot → near-LEO Depot → L1 shipyards → tug and cycler construction**. This order describes required capabilities, not a global serial mission schedule. Mission plans can run together; the AI Manager coordinates their dependencies, resources, and shared logistics.


### Equipment allocation notes (2026-12-27)

- **Early general printer:** one `3d_printed_fabricator_mk1` produces I-beams, panels, and mixed structural pieces. Its P1-versus-P2 placement remains **OPEN** pending the power audit; the additional solar farm's placement/timing follows that audit as well.
- **Later industrial printer:** `planetary_i_beam_printing_unit` is dedicated to mass production of I-beams when demand is continuous. It is later capability, **not part of Demo, P1, or P2**.
- **Large-format construction printer:** `regolith_shell_printer_mk*` is a separate boom-mounted construction printer. Its first job is protective tank-farm shells, but its intended role is broader than tanks. The current working name/ID rename is **PENDING**; do not invent a final name in this edit.
- **Craft and early surface power are distinct from the settlement grid:** RTG is craft backup. Hull solar is for craft that do not enter an atmosphere; use a deployable solar wing where hull solar is inappropriate. HLT hop/return uses battery power. At the surface, fitted hull solar plus **4× compact solar panels on the craft frame** provide the initial boost until fission is deployed.
- **Owner-confirmed settlement fission allocation:** P1 receives the second fission unit and P2 the third. The Prototype retains RTG standby and the compact-frame solar bridge. Mission manifests/profiles remain drafts and may lag this intent; do not change the allocation to match older `solar_primary` profile text.

- **P1 minimum:** PVE + TEU (gas conversion as needed), surface tank farm, partially filled/inflated tanks with protective shells, and enough power to run that chain. P1 receives the second fission unit; craft hull solar + 4× compact frame panels are the early surface bridge. A settlement solar farm and the early general fabricator are not P1 minimum requirements; their joint P1/P2 placement remains open pending the power audit.
- **Tank-shell sequence:** deploy tanks → partially fill/inflate them through the PVE/TEU chain → print shells around those tanks. Raw regolith is the fallback; conditioned fine feed is preferred, while depleted feed is not mandatory.
- **P2 tube tank farm:** print mounts on P2; fly Mk1 multi-purpose cryo tanks as cargo and move them into the farm after mounts are printed. Full tube sealing is later intent, not a P2 success criterion.
