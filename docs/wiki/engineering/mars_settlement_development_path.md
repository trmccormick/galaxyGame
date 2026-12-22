# Mars Settlement Development Path

> **Status:** DESIGN INTENT / OPTIONAL DEVELOPMENT PATH  
> **Scope:** Preferred long-term Mars vision retained from the legacy `mars_settlement` package, with the Mars-moon strategy explicitly under reconsideration.  
> **Implementation:** This page is a design reference. It is not a `missions_v2` mission definition, task list, implementation commitment, or required outcome for every generated system.

## Purpose and strategic role

This page documents one optional, long-horizon path for Mars: the preferred vision in which Mars grows into a major **industrial, logistical, and economic hub connecting the outer Solar System with the inner Solar System**.

Mars is not intended to be only a settlement that consumes imported resources. In this vision, its orbital and surface infrastructure, resource processing, advanced manufacturing, construction capacity, and transport connections allow it to aggregate resources and production from the outer system, serve inner-system markets, and support traffic and development in both directions. Mars becomes a bridge between the two regions of Sol.

This is a preferred design vision, not a guaranteed AI Manager outcome. The AI Manager and NPC organizations may pursue other viable Mars development paths, combine only parts of this one, defer it, or choose different priorities according to local conditions, economics, technology, and available infrastructure.

## Source and documentation intent

The primary historical source is the retained `mars_settlement.zip` package. It contains a broad, integrated long-term Mars program: orbital infrastructure concepts, surface footholds, industrial ISRU, advanced mining, CNT/composite manufacturing, the Valles Marineris Worldhouse, atmospheric enrichment, human settlement, and planetary warming.

The archive is being retained because it preserves the original concepts and relationships that would otherwise be easy to lose. This wiki page is the maintained design reference to consult if and when this optional path is later translated into `missions_v2`.

**We are not building `missions_v2` for this plan now.** The current work is to document the design intent and identify which parts remain useful, which need revision, and which assumptions need validation. The old package's phase labels, mission IDs, task structure, and execution order are historical source material—not a current implementation specification.


## Distinction from the Super-Mars test scenario

**Sol Mars and Super-Mars are separate design subjects.** This page concerns the actual planet Mars in the Sol system and its optional long-term role as an industrial and logistics hub connecting the outer and inner Solar System.

[Scenario: Super-Mars](../astronomy/scenario_super_mars.md) is a separate AI Manager test-bench concept: a hypothetical, moonless Mars-like terrestrial world in another star system. It explores planner reasoning when a world has no natural moons, including constructed orbital staging and possible asteroid-interception alternatives. It is not a proposed development plan for Sol Mars, and its starting conditions, resource assumptions, staging constraints, and scenario-specific mechanics must not be imported into the Sol Mars vision.

The [Foothold Planner](../logistics/ai_manager_logic.md) represents the more general planning concern: evaluating viable foothold options against a world's actual resources, moons, small bodies, accessibility, and logistics. That generic planner reasoning can apply to Sol Mars and many other worlds; the Super-Mars example remains only one distinct test case. Reusing a planning pattern does not make the scenario's world assumptions or solution mandatory elsewhere.

## Development concept

The outline below preserves the broad development logic of the archive while distinguishing the part currently being reconsidered. It describes related capabilities and dependencies, not a mandatory scripted sequence. Some industrial and scientific work may proceed in parallel when resources and infrastructure permit.

### 1. Mars orbital access and logistics foundation

**The Phobos/Deimos development architecture is OPEN; no moon strategy has been locked in.** The owner's current preference is to convert one or both moons in place into station/depot infrastructure, potentially with station-mounted slag drives. The owner is concerned this may exceed the current technology level or be impractical given the moons' size; this is an unresolved feasibility question, not a rejection or final selection. Other options include (1) following the Luna pattern by establishing mining/industrial outposts on either or both moons, manufacturing structural materials locally, and building a depot and station from those materials in a Mars analogue of the Earth–L1 setup; (2) reusing the Venus deployment option of moving suitably sized asteroids with the Asteroid Relocation Tug Mk1 into useful orbits, then adapting the conversion for Mars stations or depots; this is an existing cross-world option, not a new Mars-specific capability; (3) using Atlas, a proposed craft much larger than the Mk1 Tug, to relocate a moon; or (4) assembling Mars-orbit facilities from imported materials or other local sources. These paths may be combined or applied differently to each moon. The orbital program is a major Mars-system development track after departure from the Earth/Luna network. The mining-outpost examples supplied for review (Psyche Mining Hub, Puck Conversion Hub, and Rhea Resource Extraction) are candidate patterns, not prescribed designs. The Luna outpost is another option, not a default template.

- **Phobos and Deimos:** assess each moon independently before selecting mining-outpost, in-place conversion, or another development path. Do not preassign either moon's resource composition. Survey missions should characterize body/site composition, deposit locations and concentrations, depth, estimated quantity and accessibility, and useful surface or subsurface features. Preserve observations, provenance, and uncertainty so discoveries inform follow-on mining, conversion, and site-development decisions. A Luna-pattern mining/industrial outpost is one option: extract and process local materials, then manufacture bulk construction goods—potentially 3D-printed I-beams, panels, trusses, shielding, tanks, and other structural components—and use them to build a depot and station following the Earth–L1 setup, adapted to Mars. This is not a selected sequence or a claim that the production chain is validated.
- **Excavated Worldhouse option:** assess natural cavities first, but do not make a suitable natural cavity a prerequisite for a protected outpost. If neither a suitable natural feature nor an appropriate accessible cavity is available, the small-body tug's hollowing laser may excavate a cavity in the host body for a Worldhouse. Treat this as a deliberate construction option with site assessment, cavity dimensions/volume, structural suitability, access openings, reinforcement as needed, sealing, pressure testing, and commissioning. Keep hollowing as a site-preparation capability; it does not mean converting the whole moon or turning it into the Mars-orbit depot/station.
- **Mars orbital depot and station:** these functions may be provided by a converted moon, by a relocated-and-converted suitable asteroid, by facilities assembled separately in Mars orbit, by structures built from locally manufactured materials, or by reusing the Venus station-import option, adapted to Mars. This import option uses bulk components manufactured on Luna, with Earth supplying high-technology and specialized parts that Luna cannot yet provide. The stations could be assembled from those supplies before departure or delivered as major assemblies; the exact split between lunar manufacture, Earth integration, and Mars-side commissioning remains open. The owner expects importing both stations to be the more expensive option, but no comparative cost estimate has been established. The Earth–L1 setup is a useful functional and industrial reference, not a requirement that Mars facilities have the same physical arrangement.
- **Imported-station fallback (reused from the Venus option set):** import both station facilities using Luna-manufactured bulk components and Earth-supplied high-tech parts. This preserves a path that does not depend on successful Phobos/Deimos conversion, asteroid relocation, or establishing a Mars-side orbital manufacturing base first. It is expected to be more expensive, but that remains an owner assessment rather than a calculated result; compare launch/transfer mass, assembly location, specialized-part supply, transport capacity, commissioning, and schedule against the other options.
- **Orbital integration:** connect whichever moon outposts, converted bodies, imported stations, or separately assembled facilities are selected to Mars surface operations, transfer vehicles, cargo/crew routes, and cycler services as those capabilities become available.

No Phobos/Deimos option or sequence has been selected. In-place conversion is the owner's current preference, subject to the unresolved scale/technology feasibility question. The Luna-pattern mining-and-local-construction path, the existing Venus options of importing stations and relocating suitable smaller asteroids with a Tug (both adapted to Mars), Atlas whole-moon relocation, and independent Mars-orbit assembly remain alternatives that may be combined or applied differently to Phobos and Deimos. Importing both stations is the standing fallback if local or converted-body approaches are unsuitable, although it is expected to cost more. The precise sequence and prerequisites for initial surface deployment should be evaluated rather than assuming every orbital facility must be complete first.

Mars access and early settlement do not require full-scale artificial-wormhole capability. The infrastructure must be achievable with the transport, propulsion, construction, and logistics capabilities available at the time.

### Historical Phobos/Deimos repositioning concepts

The retained archive includes a `mars_phobos_deimos_repositioning` package and a separate `asteroid_relocation_phobos_demois_task_v2.json` exploration. These are historical alternatives, not approved mission plans. **The current Asteroid Relocation Tug Mk1 cannot reposition Phobos or Deimos.** That capability limit rules out using the current Mk1 Tug as a whole-moon mover; it does not decide what should ultimately be done with either moon. Mining outposts, preferred but technically uncertain in-place conversion, Tug relocation and conversion of suitably sized smaller asteroids, separate orbital facilities, and Atlas as a future higher-capability whole-moon mover remain distinct options.

The legacy relocation material may still inform orbital-mechanics analysis or other future small-body scenarios, but it must not be used to dispatch a Phobos/Deimos relocation mission with the current Mk1 Tug. Small-body tug capability and Atlas remain separate vehicle concerns. Atlas is the proposed new, much larger craft for whole-moon relocation—not an upgraded operating mode of the Mk1 Tug. It is one option among several, not an approved requirement or prerequisite for Mars development.

**Atlas evidence and reconstruction history:** The surviving `atlas_mars_prototype_data.json` operational-data record (last updated 2026-04-09) describes a Phobos-pattern prototype fit for moon-scale hollowing and relocation. It records 4,500 m/s maximum delta-v, 25,000 kW thermal headroom, 500 m³ base cargo capacity, 750,000 kg chassis bus capacity, eight slag propulsion engines, two hollowing lasers, four attachment clamps, twelve precision orbit-control units, and supporting modules/rigs. The original Atlas chassis blueprint was not found. `atlas_prototype_bp.json`, created 2026-11-28, is a provisional reconstruction based on the operational data and explicitly not construction-ready. It leaves dimensions, dry mass, volume, crew capacity, mounting geometry, port layout, storage, structural loads, bill of materials, cost, and assembly/maintenance specifications unresolved. The operational record is not the original blueprint and its values/fit have not thereby been independently validated. The source label "Atlas Tug - Phobos Pattern Prototype" is provenance; the owner-established distinction is that Atlas is separate from the smaller Asteroid Relocation Tug Mk1.

**Historical precursor-sequencing option (February 2026):** An owner discussion proposed sending early heavy-lift precursor missions to Phobos and Deimos before the first Tug and Cycler craft arrived, using the staged Luna buildup as a broad planning analogy. In its original context, these deliveries would survey and prepare the moons ahead of the proposed conversion/relocation work and Mars landfall. Preserve this as a historical deployment-sequencing option, not as the selected Mars plan or a fixed mission requirement. It does not select a mining-outpost, in-place-conversion, smaller-asteroid relocation, or Atlas relocation direction, and it establishes no payload manifest, launch window, craft specification, or requirement to develop both moons identically. If revisited, evaluate whether early heavy-lift deliveries improve survey and mining-outpost readiness, or support a future conversion alternative, against the actual vehicles and mission capabilities available. Source: [February 11 Gemini discussion](../../agent/archive/gemni-chats/archive/gemni-2-11-26.md).

### Exploratory asteroid-conversion alternatives for Mars orbital infrastructure

Two retained archive packages explore converting small asteroids or moons into different kinds of orbital facilities. They are useful as historical references for facility functions, not as a selected approach for Phobos or Deimos. Their conversion concepts can be compared with the Luna-pattern local-material construction path, the station-mounted slag-drive proposal, and the separate Atlas whole-moon relocation option.

**Orbital propellant depot.** The `asteroid_conversion_orbital_depot` package describes adapting a small asteroid or captured moon into a cryogenic propellant depot. Its conversion concept includes robotic surface assessment and access, interior excavation and reinforcement, utility installation, cryogenic tank modules, automated controls, high-flow refueling ports, pumps, power, and operational testing. The profile's start conditions explicitly allow either tug relocation or direct access, but its selection/relocation task list still specifies an asteroid tug and tug-assisted trajectory execution. This makes the package a useful source for the *depot conversion* concept even if a suitable body is developed in place or a different positioning method is later evaluated.

**Planetary staging and industrial hub.** The separate `asteroid_conversion_planetary_staging_hub` package describes a much larger converted body intended to support manufacturing, research, crew accommodation, cargo handling, mission staging, and orbital traffic management. Its internal development concepts—multiple access points, large cavities, structural reinforcement, industrial utilities, manufacturing/research facilities, and staging systems—may be considered independently of its original heavy-tug relocation plan. The profile and selection/relocation phase explicitly depend on heavy-tug relocation, so that acquisition method is not carried forward as a current option without redesign.

The two packages represent different scales and purposes: a **propellant depot** is a focused logistics facility, while a **planetary staging hub** is a much larger industrial and operational center. They should not be collapsed into one design or assumed to be sequential upgrades of the same body. A body already in a useful orbit could potentially be assessed for either role. A suitably sized asteroid could alternatively be relocated into a useful Mars orbit by the Mk1 Tug and then converted, provided it falls within the Tug's actual capability envelope. Atlas-style propulsion installed on a target body is a separate exploratory approach. None of these paths is selected.

The planetary-staging archive includes Venus-specific assumptions such as a 65 MW solar target and Venus-proximity optimization, as well as a 200-person crew-capacity target and large industrial quantities. Those values are historical scenario parameters, not Mars requirements or validated facility specifications. Likewise, the orbital-depot package's 120-day estimate, tank count, pump count, and other quantities are archive assumptions only. The packages' environmental-compatibility labels (including Phobos-like or Deimos-like bodies) identify intended template applicability; they do not establish that either actual Martian moon has the assumed surface material, is suitable for every proposed conversion, or can use lunar regolith processes.

For Mars, these archives inform the open facility options. Compare the Luna-pattern mining and local-material construction path; preferred but technically uncertain in-place moon conversion; Mk1 Tug relocation and conversion of suitably sized asteroids; Atlas whole-moon relocation; and independent Mars-orbit assembly.

The historical Phobos/Deimos repositioning package itself contains a useful orbital-mechanics analysis task, but its second planning task is tug-formation assembly and all three execution tasks require an `asteroid_relocation_tug`. The orbital analysis objective can inform later study; the tug-specific assembly, capture, and thrust execution steps are not current Atlas instructions. The destination orbits, maneuver feasibility, body suitability, conversion scale, and relationship between any depot and larger hub remain open.

These are exploratory references only. They do not authorize a moon-moving or moon-conversion mission. The Mars-moon architecture remains undecided; no mission/task definitions, vehicle blueprints, or implementation requirements are created by recording these concepts.

### 2. Scientific assessment and surface foothold

The archive includes a legacy-organics assessment covering Gale Crater, Jezero Crater, and Valles Marineris, alongside precursor assessment of potential surface settlement locations.

Its principal surface foothold concept is a protected outpost associated with the Noctis Labyrinthus lava-tube region. The intended capabilities include:

- Precursor mapping and assessment of candidate underground structures.
- Evaluation of stability, access, sealing potential, radiation protection, and thermal conditions.
- Deployment of power, communications, robotic operations, and initial crew-support infrastructure.
- Local extraction and processing to reduce imported consumables.
- A foothold capable of supporting later industrial development and construction.

No specific tube, cavity, or site is assumed suitable without assessment. The organics concept is a scientific survey option; its historical discovery framing, thresholds, and proposed gameplay effects require independent validation.

### 3. Industrial ISRU and resource infrastructure

The original path expands from a survival-oriented foothold into a productive industrial base. The archive describes:

- Scaling local resource extraction and processing.
- Oxygen production, liquefaction, and storage.
- Water and fuel-related processing where local resources and validated process chains support it.
- Tank farms and distribution infrastructure.
- Expanded mining and stockpiling to support large construction projects.

The important strategic transition is from an outpost dependent on imported supplies to a settlement able to support its own growth and supply other operations. Production rates, resource availability, energy requirements, and storage capacity remain to be reconciled with current game data and unit capabilities.

### Power development and the fusion dependency chain

Early Mars development must be evaluated without assuming that fusion power is already available. Solar generation is weaker at Mars than at Luna, and atmospheric dust, dust accumulation on arrays, and regional or seasonal conditions can reduce dependable output. Mars's roughly 24.6-hour day/night cycle is much shorter than Luna's roughly two-week night, however, so the storage and continuity problem is different rather than uniformly worse. Site conditions, generation mix, storage, backup capacity, transmission, and industrial duty cycle all matter.

The long-term Mars vision includes energy-intensive mining, refining, electrolysis, materials processing, manufacturing, and infrastructure construction. Fusion could eventually support these loads, but it must not be treated as an immediately available utility or as a free technology unlock. Early Mars may not yet possess the industrial base needed to manufacture, maintain, or replace the specialized systems on which a fusion installation depends.

This creates a potential **industrial bootstrap dependency**:

- **Reactor and plant delivery:** the reactor, power-conversion equipment, shielding or containment systems as applicable, controls, cooling/thermal-management equipment, and installation machinery must be transported to Mars or developed through another viable route.
- **Specialized materials and components:** reactor-specific materials, precision components, electronics, sensors, control systems, and other critical inputs must be available at the required quality. Which materials and consumables are required depends on the eventual reactor design and remains OPEN.
- **Fuel and operating supply:** the fuel cycle, replenishment requirements, processing equipment, and any breeding or recycling systems must be established for the selected technology. No particular fusion fuel cycle or local Mars resource source is assumed here.
- **Operations and maintenance:** trained personnel or sufficiently capable automation, diagnostics, repair tools, replacement parts, and safe operating procedures must be available. A reactor that can be delivered but cannot be reliably maintained is not dependable industrial power.
- **Industrial prerequisites:** mining, refining, precision manufacturing, chemical processing, and logistics may be needed to support some or all of the above. Early Mars may lack these capabilities, creating a circular dependency between fusion-supported growth and the industry needed to support fusion.
- **Redundancy and resilience:** the AI should account for outages, maintenance intervals, critical spares, backup generation, and the consequences of losing a major power source. One imported reactor should not automatically be treated as an indefinitely reliable foundation.

An imported, externally manufactured fusion plant could still be a way to help bootstrap Mars industry. That is a possible way through the dependency, not proof that the dependency disappears: the AI must account for the cost and availability of the reactor, its supporting systems, its fuel/operating chain, transport, installation, maintenance, and replacement. A locally supported fusion industry is a later capability, not an assumed starting condition.

For future AI Manager evaluation, distinguish at least three states:

1. **Pre-fusion operation:** score sites and proposed industries using the generation, storage, distribution, and backup technologies actually available at that time.
2. **Imported fusion with external support:** evaluate whether a delivered plant can be installed and operated using imported critical materials, components, fuel-cycle support, expertise, and spares.
3. **Locally supported fusion:** evaluate whether Mars can manufacture or reliably source critical components and operating inputs, maintain the plant, and replace major systems without a fragile single-source dependency.

The same site or industrial proposal may score differently in each state. A location suitable for mining may not yet support continuous refining or advanced manufacturing. Fusion availability should therefore be assessed against the proposed operation's actual power demand and the maturity of its supporting supply chain, not represented as a universal binary technology flag.

This is an open long-term dependency to research. It does not establish that Mars must develop fusion locally, that fusion is required for every Mars settlement, or that a particular imported reactor design is selected.

### Recovered helium-3 supply concept

The frozen [Luna Base Establishment mission profile](../../mission_profiles/LUNA_BASE_ESTABLISHMENT.md) identifies helium-3 (He-3) recovered from lunar regolith by TEU processing as a potential fusion resource. Its market concept has LDC export He-3 to Earth during the early period for fusion research, then supply growing local demand when Luna and L1 fusion power plants become available, with longer-term He-3 fuel demand supporting inner-system expansion.

The same profile explicitly marks dedicated He-3 fuel processing as **untested**. It proposes isotope handling, fuel preparation, and high-value storage/containment as facility functions, while warning that an existing uranium-focused reprocessing blueprint is only a structural reference and must not be used as a direct He-3 facility specification. This is a candidate supply-chain input to evaluate if a future Mars reactor uses He-3; it does not establish that Mars itself has a He-3 plant, that all fusion designs use He-3, or that a complete He-3 fuel cycle is available.

The frozen tug and propulsion references also mention helium-3 or deuterium/helium-3 in **fusion propulsion** configurations. Those references concern vehicle propulsion and must not be treated as specifications for stationary settlement reactors. A separate [Atmospheric Harvesting](../infrastructure/atmospheric_harvesting.md) page sketches a gas-giant hydrogen/He-3 separation stream, but its feed concentrations, separation stages, and estimated yield are explicitly proposed placeholders, not a validated source or processing chain. Keep it as a distinct research option rather than combining it with lunar-regolith TEU recovery. Reactor fuel choice, isotope processing, source selection, and any Luna/outer-system-to-Mars delivery route remain OPEN.

### Historical volatile-fed chemical power option

The frozen [Planetary Terraforming SOP](../../gameplay/PLANETARY_TERRAFORMING_SOP.md) describes a separate chemical-energy route for Mars: imported Saturnian hydrogen combined with imported Venusian oxygen, producing water and released energy through the reaction

\\[2\\mathrm{H_2} + \\mathrm{O_2} \\rightarrow 2\\mathrm{H_2O} + \\text{energy}\\]

The SOP presents this as a potential high-capacity surface-power and hydration source for lava-tube bases, Worldhouse construction, and Bio-Nursery Dome life support. It is distinct from the same document's Martian Sabatier route, which combines hydrogen with native CO₂ to produce methane and water. Neither route is fusion power.

This remains a **historical option to preserve, not an early-Mars baseline**. The SOP assumes a Saturn-to-inner-system hydrogen supply and Venusian oxygen exports; the source does not specify the power-conversion equipment, efficiency, storage and delivery requirements, operating scale, or how the route competes with local generation and other imports. Current planning defers long-range Venus/Titan harvesting until later HLT capability and supporting depot/tanker/cycler infrastructure exist. The chemical-power route must therefore be re-evaluated against the logistics and industrial capabilities actually available when Mars develops; it is not evidence that this supply chain is already operational or that the AI Manager should assume it.

### 4. Advanced mining and material stockpiling

The archive's construction-supporting mining program includes large-scale silica extraction for glazing, iron-bearing material extraction and steel production for structural members, rare-earth and specialty-material sourcing, underground mining networks, and large stockpiles with quality control and preservation.

These activities provide the material base for large habitats and industrial expansion. The specific deposits, yields, processing efficiencies, and required stockpile quantities are not established by the archive and must be validated.

### 5. Advanced materials and CNT/composite manufacturing

The retained CNT-foundry concept uses Martian atmospheric carbon feedstock together with processed regolith-derived metals and other inputs to produce carbon nanotubes, titanium alloys, and advanced composites.

The concept matters to the hub vision because it gives Mars a potential high-value manufacturing and export role, rather than limiting its economy to raw-resource extraction or local consumption. It also supports the archive's large-scale construction ambitions.

The foundry was described as a parallel industrial development strand, not necessarily something that must wait for every surface-settlement milestone. Its feedstock assumptions, separation and processing chains, power demand, product quality, production rates, and export economics remain unvalidated. The archive's numerical performance claims are not approved game values.

### 6. Planetary protection and atmospheric retention

The legacy plan includes an artificial magnetosphere near Mars–Sun L1 as a long-term atmospheric-retention capability. Its role is to reduce atmospheric loss and support later atmosphere-building work.

The source package describes a progression from an initial fusion-powered installation toward later “EM-Core” and wormhole-stabilized upgrades. Those technology tiers and performance figures are historical proposals, not established specifications. The owner has clarified that Exotic Matter's current design use is portals and AWS, while older work likely explored it as an alternative energy source. That historical option is preserved but is not part of the current Mars settlement or magnetosphere power baseline. The “EM-Core” term and wormhole-stabilized tier remain unresolved; neither should be treated as an established Exotic Matter-powered shield upgrade. The magnetosphere's engineering, power architecture, deployment location, retention performance, maintenance, and relationship to current wormhole technology require separate validation.

This is a long-horizon planetary-engineering capability, not a prerequisite for the first orbital foothold or initial surface settlement.

### 7. Valles Marineris Worldhouse

The Worldhouse is one of the archive's defining megastructure concepts: a large protected and pressurized inhabited volume associated with Valles Marineris.

The proposed construction approach includes:

- An I-beam or ribbed structural framework.
- Aerogel-insulated panel systems and sealing.
- Construction and maintenance access, including a dedicated maintenance-robot transport network.
- Pressurization, environmental control, and life-support integration.
- Incremental habitat zoning and development within the protected volume.

The archived Safeguard concept describes an incremental progression from open terrain, to structural framework, to sealed panels, to developed habitat. The Worldhouse is a major optional expansion objective in this path, not a condition that every Mars settlement must satisfy. Structural spans, pressure loads, material quantities, thermal behavior, construction rates, and life-support scaling require engineering review.

### 8. Atmospheric enrichment and external resource connections

The archive proposes long-range atmospheric imports and gas balancing, including Venus as a major CO₂ source and other outer-system sources for additional volatiles. It also connects water/oxygen supply to Ceres development and broader interplanetary logistics.

This strand is deliberately long-term. **Venus and Titan long-range harvesting are not part of the early Mars baseline.** They are deferred until the appropriate later HLT capabilities—Mk2 and Mk3—and supporting depot, tanker, and cycler infrastructure are available. Their eventual contribution can be evaluated as those capabilities mature; the old manifest does not authorize early deployment or establish a viable transport chain.

The archive's specific source assignments (including Venus, Titan, Saturn, Jupiter, and Ceres), gas recipes, import volumes, and atmospheric targets remain proposals to evaluate. Mars's hub role depends on building a sustainable two-way logistics economy, not on assuming that every proposed source is available or that Mars must import all of its strategic inputs.

### 9. Human settlement, industrial society, and planetary warming

The legacy path extends beyond a technical outpost into a larger human settlement and civilization, with population centers, advanced manufacturing, economic development, and local institutions. It then describes long-horizon planetary warming and broader terraforming concepts, including orbital solar reflectors, atmospheric aerosols, and surface-albedo modification.

These are distinct but related development goals. The growth of a human settlement, the construction and operation of protected habitats, the expansion of industrial capacity, and planetary-scale environmental engineering need not be one indivisible project. Their timing and relationship should be evaluated against the actual infrastructure, economic demand, environmental model, and available technology.

The archive's warming targets, biological milestones, gas quantities, and claims about the speed or completeness of terraforming are not established values.

**Historical orbital-reflector sourcing option (February 2026):** An owner discussion raised the possibility of sourcing high-mass support structure for a large Mars reflector from Ceres or the wider Belt, avoiding the cost of lifting bulk structural material out of Mars's gravity well, while treating the reflector panels as a separate, potentially imported high-value component. This is a candidate logistics split, not a selected procurement plan or a validated structural design. The later [Modular Orbital Panel Swarms](../infrastructure/modular_orbital_panel_swarms.md) direction identifies Venus-sourced CNT feedstock as the preferred early panel-frame source and lunar aluminum or an equivalent reflective layer; that later panel concept does not by itself settle the source of large-scale support structure. Structural mass, solar-radiation-pressure loads, orbital/attitude stability, anchoring, and any active station-keeping remain engineering questions. Do not assume that adding mass alone prevents a reflector from behaving like a solar sail. Source: [February 11 Gemini discussion](../../agent/archive/gemni-chats/archive/gemni-2-11-26.md).

## Economic and logistics identity

For this preferred path, Mars's strategic purpose is to become a system-wide industrial and logistics connector:

- **Outer-system to Mars:** aggregate selected resources, materials, and products from the belt and outer-system settlements through viable transport networks.
- **Mars as a processing and manufacturing center:** refine resources, manufacture advanced materials, build and maintain infrastructure, and support ships and settlements.
- **Mars to the inner system:** distribute useful materials, manufactured goods, services, and logistics capacity toward inner-system markets and infrastructure.
- **Two-way network:** Mars also receives inner-system equipment, specialized inputs, people, and trade. It is a hub, not a one-directional export point.

This strategic identity supersedes the archive's narrow description of Mars as primarily a resource consumer. Imports remain necessary, especially during early development and for specialized inputs, but they are not the intended permanent economic identity of Mars in this vision.

The exact trade routes, corporate roles, currencies, depot locations, fleet capacity, and economic balance are not fixed by this page. They should be developed consistently with the wider NPC economy and logistics model.

## What is retained, what is changing, and what remains open

| Area | Documentation treatment |
|---|---|
| Mars as an inner/outer-system industrial and logistics hub | Core intent of this optional preferred path |
| Surface foothold, industrial ISRU, mining, stockpiling | Retain as major development strands; validate scale and details |
| CNT/composite foundry and advanced manufacturing | Retain as an important industrial/export concept; validate inputs and outputs |
| Valles Marineris Worldhouse | Retain as a major optional megastructure concept |
| Magnetosphere, atmospheric enrichment, warming | Retain as long-horizon planetary-engineering concepts; validate prerequisites and assumptions |
| Phobos/Deimos development | OPEN: survey-led mining outposts, in-place conversion to station/depot infrastructure, and separate Mars-orbit facilities remain options; choose per moon and actual capabilities |
| Venus/Titan long-range harvesting | Defer until HLT Mk2/Mk3 and supporting logistics are available |
| Legacy phase labels, mission IDs, task structures, manifest and profile | Historical organization only; do not treat as current `missions_v2` design |
| Resource yields, production rates, costs, technology claims, and terraforming numbers | Unvalidated source assumptions; do not promote to game data without review |

## Archive reconciliation notes

The legacy package is a complete long-term plan, but its files contain organizational inconsistencies that must be reconciled if this path is ever rebuilt:

- The README repeats a Phase 1 heading and describes moved or renamed phases, while some JSON filenames and their internal phase labels disagree.
- The orbital profile focuses on the orbital establishment package and does not represent the full settlement and terraforming program described by the README.
- The organics assessment appears in the profile but is not consistently represented in its completion conditions.
- The manifest bundles multiple craft and long-range capabilities that do not establish current fleet availability or early-mission feasibility.
- The README labels some work as implemented; those labels are statements from the historical package and are not verification of current GalaxyGame code.

Do not resolve these conflicts by trusting a filename, phase number, README heading, or mission ID in isolation. Preserve the underlying concepts and intended relationships, then reconcile the source material against current design decisions when a future implementation effort is authorized.

## Future translation boundary

If this optional path is selected for future implementation, this page—not the legacy archive's old task structure—should be the design starting point. At that time, the plan can be decomposed into `missions_v2` objectives and tasks, with dependencies, parallelizable work, alternative routes, and technology/economic constraints represented in the current system.

That future translation must preserve the strategic intent while allowing the AI Manager to choose among viable options. It must not turn this preferred Mars vision into a mandatory outcome for every system or every NPC development run.

Until that work is explicitly started, this remains a maintained design reference only. No `missions_v2` tasks, mission profiles, blueprints, application code, or runtime behavior are created or implied by this document.


## Owner-confirmed Mars transport and buildout options (2026-12-04)

The Asteroid Relocation Tug Mk1 can move suitable smaller asteroids within a size/mass limit that remains to be defined; it cannot move Phobos or Deimos. One Mars alternative is to identify appropriately sized asteroids, relocate them into useful Mars orbits, and convert them into station/depot infrastructure. This is distinct from Atlas relocation of an entire moon and from converting Phobos or Deimos in place. Candidate target sizes, composition, destination orbits, maneuver requirements, and conversion economics need assessment.

Cyclers are reusable transportation vehicles, not permanent stations. They can deliver mining and construction equipment and temporarily stage near Phobos or Deimos while the mining outposts are established. A temporary cycler foothold may support the transition to dedicated facilities, but it does not replace permanent infrastructure.

Atlas is the proposed much larger Moon Mover for bodies beyond conventional Tug capability, with Phobos and Deimos as intended applications. It remains a separate option from using the Mk1 Tug to move suitably sized asteroids. Neither whole-moon relocation nor smaller-asteroid relocation is selected as the Mars plan.

No final Phobos/Deimos or Mars orbital architecture has been selected. The AI Manager's future option evaluation should compare Luna-pattern mining and local construction, in-place moon conversion, Mk1 Tug relocation and conversion of suitably sized asteroids, Atlas whole-moon relocation, separate Mars-orbit assembly, and combinations of these approaches. The owner's preference for in-place moon conversion should remain recorded as a preference, not silently promoted to a selected plan. Evaluation depends on survey findings, technology level, body size, transport capacity, resource availability, cost, risk, and mission objectives. Do not hard-code one path or treat the current Mk1 Tug as capable of whole-moon relocation.


## Mars atmospheric oxygen and buffer-gas production — planned baseline unit

Mars's thin CO2 atmosphere supports a local, continuous production path rather than Luna's regolith-harvester escalation pattern. The planned baseline is a **MOXIE-analog atmospheric processing unit** deployed as standard Mars settlement infrastructure, not a rare/special mission asset:

- Intake and compress Mars atmosphere.
- Feed a generic multi-output gas-separation chain.
- Produce O2 from CO2 through the MOXIE component for habitat breathing.
- Capture N2 and trace gases from the same intake as buffer-gas supply.
- Operate on site continuously under normal conditions; no separate raw-material harvest-and-transport step is required.

This is a Mars-specific self-fulfillment branch. Leaks, equipment damage, or population growth may create shortfalls, but the first response is to repair, scale, or reinforce local production capacity and/or top off local supplies. Do not reuse Luna's default “dispatch a regolith harvester” branch for Mars atmospheric shortages. Keep the AI Manager's escalation model body-aware and pluggable.

**Open:** exact unit/blueprint name, throughput and capacity, power draw, whether N2/buffer storage is integrated or paired, and how capacity expansion is represented (additional unit deployment versus an expansion job). No numerical values or implementation shape are approved by this design note. The current AI priority architecture also allows locally available Argon to substitute for human habitat buffer gas at suitable partial pressure; Argon does not replace N2 for agricultural modules. That remains a complementary contingency, not a replacement for the planned multi-output atmospheric unit.
