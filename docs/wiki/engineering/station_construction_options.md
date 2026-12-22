# Station Construction Options

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-14  
> *Audit Summary:* Not yet verified against code. Only points marked ESTABLISHED INTENT were stated by the owner.

**Status**: DIRECTION / OPEN (Sol bootstrap ESTABLISHED)  
**Last Updated**: 2026-11-14  
**Related**: [Venus Industrial Development Options](venus_industrial_development_options.md), [Orbital Body Conversion and Positioning Options](orbital_body_conversion_and_positioning_options.md), [artificial_magnetosphere.md](../infrastructure/artificial_magnetosphere.md), [terraforming_options.md](../infrastructure/terraforming_options.md), [propulsion_and_heavy_tug_economy.md](../infrastructure/propulsion_and_heavy_tug_economy.md), [settlement_progression_and_footholds.md](../player/settlement_progression_and_footholds.md), [settlement_ownership_and_governance.md](../player/settlement_ownership_and_governance.md), surface habitat and power pages, AI Manager economic loops

This page is the wiki home for orbital station and depot construction options. The governing rule is that these are **options** the AI Manager evaluates against local mass, fuel, craft class, existing infrastructure, and timeline. Nothing is hard-scripted as the single required path beyond the required Sol bootstrap.

**Purpose of the work:** The AI Manager establishes footholds, stations, and supporting infrastructure to **open locations for people and players**. Equipment and industry are means to that outcome, not the end goal.

Generated systems will not match Sol. Different moons, no moons, dry rock, ice, different asteroid populations, and different fuel availability mean a single scripted sequence fails outside the origin system. Sol is the training ground where the option set is exercised; the same options travel outward and are re-ranked by local inventory.

---

## Design Principles

1. **Options, not scripts.** The AI Manager scores available paths; local conditions and tech generation decide which (or which mix) is used. Missions define the desired outcome; they do not prescribe a fixed sequence of every harvest, process, and build step.
2. **Material preference order** (highest to lowest):
   - Local orbital material (bodies already in useful or near-useful orbits)
   - Relocate a small body, then hollow and fit-out
   - Surface-sourced local materials (then launch to orbit)
   - Imports from outside the system
3. **Fuel is always a cost.** Any mass that must change orbit or leave a gravity well consumes propellant. Fuel availability and production rate are first-class inputs into every option. ISRU-first remains the default pressure. Do not assume ice or volatiles on a body until survey supports it.
4. **Orbital presence first (default outside origin system).** Prefer establishing an orbital industrial node before heavy surface commitment when local conditions allow. Surface footholds are then fed from the orbital layer.
5. **Required Sol bootstrap (ESTABLISHED).** The current owner-confirmed order is Luna foothold → L1 Depot → second depot near LEO → main station / shipyard infrastructure. Luna supplies bulk industrial output; Earth remains the source for specialized and high-tech imports as needed. Older frozen plans that place the LEO depot before the Luna foothold or L1 Depot are historical, not the current sequence.
6. **Reproduce the proven pattern where possible.** Luna → Earth–Moon L1 is the reference template at a given intensity (e.g. enough industry for a small ISS-scale crew and material to build the orbital station/depot). Other systems adapt the same logic to whatever low-gravity sources they actually have.
7. **New foothold → NPC Development Corporation.** When the AI Manager establishes a new foothold settlement, it generally forms a new NPC Development Corporation on that world or celestial body to own and oversee the settlement’s development. Ownership is explicit from day one and remains distinct from any later Colony governance (see settlement ownership and governance).
8. **Craft roles and scale limits stay distinct.** Cyclers are reusable transport vehicles that can temporarily deliver equipment and stage early construction/mining operations; they are not permanent stations. The Asteroid Relocation Tug is a separate space-only platform for smaller-object relocation within its capability. It cannot move Phobos or Deimos. Atlas is the much larger Moon Mover intended for bodies beyond tug capability; Atlas remains under design.
9. Early controlled-Sol runs and missions_v2 / profile rake testing exercise the option set; they do not lock a single sequence beyond the required Sol bootstrap.
10. **Atlas is a separate large-body movement capability.** Atlas is the much larger Moon Mover, intended to reposition bodies beyond conventional tug capability, with Phobos and Deimos as intended applications. Its architecture, propulsion, target interface, performance, and whether propulsion is carried by the craft or installed on the target remain under design. Earlier target-installed propulsion concepts are exploratory options, not a finalized specification.


### Fixed bootstrap, flexible expansion

The Luna, LEO, and Earth–Moon L1 infrastructure buildout is the constrained Sol-system bootstrap, not merely one candidate among equally practical alternatives. The owner-confirmed sequence remains Luna foothold → L1 Depot → second depot near LEO → main station / shipyard infrastructure. There are few practical alternatives for establishing this initial industrial and transportation foundation, so the AI Manager should treat the bootstrap dependencies and required locations as fixed planning constraints rather than freely score them away.

Once that foundation is established, development beyond it becomes substantially more flexible. The AI Manager should evaluate and score the reusable options at each subsequent destination, considering local resources, technology, existing infrastructure, transport and fuel, cost, schedule, and craft capability. It may choose one approach or combine approaches; the owner's preference is an input/context, not a predetermined AI Manager selection. This applies across locations, not only Mars or Venus. Luna/LEO/L1 establish the foundation; they do not prescribe the architecture or sequence for every later settlement.

---

## Working orbital structure and logistics concepts — under validation

Real-world proposed orbital structures are useful references for planning station form, scale, rotation, and environmental enclosure. The designs being explored should fit the common settlement model, but the concepts remain untested until the Luna, LEO, and L1 buildouts exercise them. Do not infer a complete facility taxonomy or assume every proposed nesting and operational-fit relationship is already supported by code.

A station is a structure. An orbital settlement may consist of one station alone or group multiple structures. A larger station may accommodate a shipyard, depot, and other facilities or structures; alternatively, some capabilities may be separate structures. Their arrangement and scale should follow operational needs.

The shipyard is an **assembly and repair structure**, not a parts-manufacturing industry. It primarily needs storage for supplied components, robots to handle the work, and supporting hardware for positioning, joining, installing, and inspecting craft components. The same basic hardware is used to assemble a new craft or repair an existing one. The shipyard does not manufacture the parts.

The depot has a separate function: it stores and supplies fuel to spacecraft. A shipyard and depot may therefore operate together as complementary orbital infrastructure without becoming the same facility.

The supply model is intended to generalize across worlds: local industry produces the bulk materials and components that local resources and capabilities allow; anything that cannot be produced locally is imported. In the initial Sol buildout, Luna supplies bulk materials and large structural components, while Earth supplies fine electronics, processors, sensors, precision instruments, and other specialized components. Orbital shipyards assemble and repair craft from those supplied items, and depots provide fuel.

The physical blueprint describes the structure and what it can accommodate. Operational data may describe a recommended fit, while installed configuration records what is actually present. The precise representation of internal structures, supporting hardware, storage, and robotics remains subject to validation against the existing templates and runtime.

## Atlas Moon Mover — DESIGN OPEN (OWNER CLARIFICATION 2026-12-04)

The Asteroid Relocation Tug and Atlas have distinct mission roles. Conventional tugs move suitable smaller asteroids within a size/mass limit that remains to be established; they cannot move Phobos or Deimos. Atlas is the much larger Moon Mover intended to move bodies beyond tug capability, with Phobos and Deimos as intended applications. Atlas remains in design. Previous concepts involving Atlas establishing propulsion engines integrated directly into a target moon remain possible engineering approaches, not an approved or finalized architecture.

**OPEN engineering work:** Atlas hull/chassis and landing/anchoring arrangement; excavation and structural preparation; engine type and count; embedded versus structurally attached geometry; thrust magnitude and vectoring; power generation and distribution; reaction-mass source, processing, and feed; thermal rejection; control/communications; construction time and materials; staged commissioning and safety; total relocation duration and orbital objective. No thrust, power, engine count, or mission duration is established by this direction.

---
 
## Earth–Moon Reference Pattern (required Sol bootstrap)

Earth / L1 is the **required origin-system bootstrap**, not merely a preferred exception.

- Humans begin on the surface of the home world. The first orbital presence must be built by leaving that surface.
- **Required sequence (ESTABLISHED; owner-confirmed 2026-11-21):** establish the **Luna foothold**, then the **L1 Depot**, then the **second depot near LEO**, and then the **main station / shipyard infrastructure**. Luna supplies bulk industrial output; specialized and high-tech imports continue to come from Earth as needed. These open the wider system.

**Preferred industrial path, not sole option (DIRECTION):** The Luna → L1 spine is preferred because bulk mass from Luna is far cheaper long-term than lifting the same mass from Earth. Earth-origin orbital assembly and direct Mars/Venus legs remain valid options the AI Manager may score; they are typically higher mass-lift and fuel cost. Preference is long-term mass economics, not a hard ban on Earth-sourced paths.

- **Only realistic construction path once Luna is available:** Luna sources and builds → feeds Earth–Moon L1.
- Earth does not yet possess asteroid-moving tugs. Asteroid-relocation options therefore require the L1 presence to exist first (so tugs and supporting industry can be built and operated from L1).
- Building large shipyards in LEO and lifting the bulk of mass from Earth is possible in principle but is not cost-effective once the Luna → L1 pattern is available. It is treated as an inferior option.

Outside the origin system the preferred pattern flips: start with orbital presence when possible, then feed surface activity from orbit. Station and depot *functions* remain necessary as infrastructure expands; their physical arrangement, scale, and construction style stay open to local conditions.

---

## Mars Option Set

Mars follows the default **orbital-first** pattern (unlike Earth). Phobos and Deimos are available low-gravity orbital sources. **No single path is correct.** The owner's current preference is to convert one or both moons in place, but this may exceed the available technology level or be impractical at the moons' scale. Another alternative reuses the small-body relocation approach already included in the Venus option set: use the Mk1 Tug to relocate suitably sized asteroids into useful Mars orbits and convert them. This is not a new Mars-specific capability; the destination, target suitability, and conversion plan must be adapted to Mars. Other options include Luna-pattern mining and local construction, Atlas whole-moon relocation, and independent orbital assembly. A final standing fallback reuses the Venus option of importing station facilities, adapted to Mars: Luna supplies the bulk components it can manufacture, while Earth supplies high-technology and specialized parts. The owner expects this imported-station path to be more expensive, but no comparative estimate has been established. The AI Manager scores local mass, fuel, craft class, survey results, technology, import/transport requirements, and timeline, then chooses (or mixes) options.

### Off-world fabrication as an interplanetary supply network

The lunar industrial pattern can inform Mars and later Venus without requiring either world to copy Luna's settlement sequence. The objective is to develop local capacity to turn available feedstocks into useful bulk construction goods—such as panels, I-beams, trusses, shielding, tanks, and other 3D-printed or assembled components—and export them where demand exists.

- **Luna** is the early demonstrated-pattern candidate: local resources and industrial fabrication can support settlement growth and later orbital construction.
- **Mars** can develop comparable fabrication using its own surface resources and/or orbital facilities. Phobos and Deimos may offer attractive production and export sites because their surface gravity is far lower than Luna's, potentially reducing the energy needed to export manufactured mass. The overall economics remain open: microgravity handling, anchoring, excavation, feedstock quality, processing, power, equipment deployment, and transport infrastructure may offset some of the gravity advantage.
- **Venus** may supply its own orbital network and interplanetary customers through its atmospheric and materials industries, including CNT-based panels and composites where the feedstocks and processes support them. This complements rather than automatically replaces metal and other structural-material supply.
- **Earth** remains the source for high-technology components and specialized systems that off-world industry cannot yet manufacture economically; it is not the intended source of bulk station mass.

This is a distributed industrial capability, not a fixed three-world supply contract. Each location's production mix, export capacity, and economic advantage should be evaluated independently. For the Mars imported-station fallback, the intended division is Luna for bulk components and Earth for high-tech parts; importing the two station facilities is expected to be the higher-cost path, but that expectation still needs an actual mass, transport, and cost comparison.

### Mars-specific settlement design: reuse capabilities, not Luna's mission sequence

Mars is not a second Luna, and its settlement mission should not be a copy of the lunar precursor or lunar settlement sequence. Some capabilities and operating patterns may be reusable—robotic survey and site characterization, staged equipment deployment, power and communications, local resource assessment, excavation and protected-volume preparation, ISRU, maintenance, and logistics—but the mission sequence, equipment package, site choices, resource assumptions, and priorities must be designed around Mars.

- **Survey Mars-specific opportunities first.** Phobos, Deimos, Mars orbit, and the Martian surface are distinct operating environments. Their resource inventories, useful sites, access costs, and strategic value must be assessed independently; do not assume both moons need the same outpost or role.
- **Reuse capabilities selectively.** Lunar experience can inform robotic deployment, mapping, resource prospecting, power/comms setup, excavation, habitat sealing, and local fabrication where those capabilities fit the Martian objective. Reuse does not mean copying the lunar mission manifest or task order.
- **Keep the settlement objective distinct from orbital infrastructure.** A moon outpost does not automatically become a depot or station. Orbital depots, transfer hubs, moon operations, and surface settlements are separate choices that may support one another.
- **Choose the enclosure and worksite strategy from local evidence.** A natural void, a protected surface feature, or an excavation-created cavity may be considered where appropriate. The existence of a cavity does not prove it is structurally sound or habitable; geometry, stability, radiation and thermal conditions, access, sealing, and life support all require assessment.
- **Do not prescribe two-moon development.** The AI Manager may prioritize Phobos, Deimos, Mars orbit, the surface, a combination, or defer a location. Any test baseline should exercise the selected Mars mission design rather than assume identical Luna-pattern outposts on both moons.
- **Treat delivery and fuel as real constraints.** Cycler/HLT delivery, imported propellant seeding, local production, and later station construction are options to evaluate against craft capability, inventories, transfer windows, and existing infrastructure.
- **Keep Atlas separate from initial settlement.** Atlas large-body movement and whole-moon relocation are later, independent strategic/engineering options—not prerequisites for early Mars access or settlement.

The reusable element is a library of capabilities and lessons, not a mandatory Luna-to-Mars script. Mars-specific mission design remains OPEN and should be informed by its own archived proposals, surveys, logistics analysis, and strategic objectives.

**Historical Mars gateway proposals:** See [Mars Settlement Development Path](mars_settlement_development_path.md). The older Phobos/Deimos role assignments are retained source concepts; the moon strategy is under reconsideration.

### Mars settlement development path — optional preferred vision

The retained `mars_settlement` archive is the source for a complete long-term Mars development vision, not a loose collection of unrelated options. Its strategic intent is for Mars to grow into an industrial and logistics hub connecting the outer Solar System with the inner system. The wiki's maintained reference is [Mars Settlement Development Path](mars_settlement_development_path.md).

That path includes a Mars orbital/logistics foundation, scientific assessment, a protected surface foothold, industrial ISRU and tank farms, advanced mining and stockpiling, CNT/composite manufacturing, planetary protection, the Valles Marineris Worldhouse, atmospheric enrichment, human settlement, and long-horizon warming/terraforming. These are related development strands in one optional vision; they are not a required scripted sequence or a guaranteed AI Manager outcome.

**No Phobos/Deimos development architecture or fixed moon role has been selected.** The archive's Phobos hybrid manufacturing/resource-processing station, Deimos fuel depot/crew-staging hub, and dual-station network are historical concepts for comparison, not approved roles or prerequisites. Mining outposts, in-place moon conversion, and separately built Mars-orbit facilities remain options; assess each moon independently. Do not discard the broader Mars plan when revising the moon concepts.

The archive also contains inconsistent legacy phase labels, profile coverage, filenames, and mission metadata. Preserve the concepts and intended relationships; do not infer the canonical design from old phase numbers or filenames. Its resource figures, production targets, and technology claims require validation. Venus/Titan long-range harvesting remains deferred until HLT Mk2/Mk3 and supporting logistics are available.

This is documentation only. No `missions_v2` task or profile design is being built now. If the optional path is selected for future implementation, the Mars development page is the maintained design source.
 
**Dry moon:** structural feedstock may still be valid early; propellant stays imported (or from another known source) until a deliberate later path is chosen. A dry body does not automatically imply a slag-drive or hollowing program. However, an in-place conversion concept may deliberately excavate material and use suitable slag as reaction mass for station-mounted slag drives. This is a proposal to evaluate, not an established capability or a validated propulsion design; fusion and other propulsion systems have separate material and infrastructure requirements.

### Other options the AI Manager may score

1. **Pure orbital assemble**  
   Deliver modules to Mars orbit and assemble station/depot with little or no moon work. Faster structure possible; weaker local-mass story.

2. **Import complete (or major) stations from L1 → assemble in Martian orbit**  
   Use existing L1 industry to build station units, ship them, final assembly at Mars. High import mass and fuel/time cost; useful bootstrap or parallel top-up when local feed is slow.

3. **In-place moon conversion with station-mounted slag drives**  
   Excavate and fit out a moon as station/depot infrastructure while it remains in its natural orbit. A leading feasibility proposal is to use suitable excavated slag as reaction mass and install slag drives on the converted station. Those drives could provide station-keeping and, if the propulsion system and orbital mechanics support it, make very gradual orbital adjustments over long periods. This does not require the current Mk1 Tug to relocate the moon. The concept remains unvalidated: excavation throughput, usable slag properties, drive design, power, thrust, attitude control, structural loads, orbital safety, and achievable adjustment rates all need engineering study. It is a candidate path, not a locked architecture.

4. **Small-asteroid capture → relocate → convert**  
   Requires an asteroid relocation tug. The Mk1 Tug can relocate suitable smaller asteroids within its actual capability envelope. For Mars, an appropriate asteroid could be moved into a useful Mars orbit, then hollowed, reinforced, and converted into a station shell, depot, or industrial platform. Target mass, composition, structural suitability, transfer delta-v, destination orbit, and conversion cost require assessment. The slag-engine / hollowing loop belongs to the tug's own relocation operations. Do not infer that Mk1 can relocate Phobos or Deimos.

5. **Atlas large-body movement**  
   Atlas is the much larger Moon Mover intended to move bodies beyond conventional tug capability, with Phobos and Deimos as intended applications. The craft and its propulsion/target interface remain under design. Earlier concepts in which Atlas establishes propulsion engines integrated into the target moon are exploratory engineering options, not a finalized architecture.

6. **Atlas whole-moon relocation mission**  
   Atlas is the intended large-body movement capability for targets beyond conventional tug limits, with Phobos and Deimos as intended applications. This is distinct from the Tug's smaller-asteroid mission. Atlas remains under design; neither its propulsion architecture nor a Phobos/Deimos deployment schedule is finalized.

7. **One-moon versus two-moon development**  
   Score developing Phobos first, Deimos first, both in parallel, or one after the other. There is no fixed two-moon settlement-script baseline. The live AI Manager may choose Phobos first, Deimos first, both in parallel, one after the other, or neither initially when resource, transport, cost, risk, or strategic conditions favor another path. Additional cyclers are another capacity option, not an automatic requirement.

8. **Surface-first**  
   Usually scores poorly against orbital-first default; only when orbital options are blocked or clearly worse.

9. **Orbital ring / spinning habitat (advanced, OPEN)**  
   Large equatorial orbital ring or spinning habitat providing Earth-normal (~1g) living volume and tethered surface access while planetary terraforming is incomplete. Staging, shipyard, and industrial roles possible. Requires high industrial capacity, structural mass, and power; scored only when tech and materials allow. Not part of the early lean path.

Magnetosphere / L1 shield construction remains **independent** of moon relocation or moon-as-station choices (see [artificial_magnetosphere.md](../infrastructure/artificial_magnetosphere.md)). High-throughput atmospheric injection cares that a shield is active; it does not require Phobos or Deimos to be moved.

### Mars L1 infrastructure sub-options (DIRECTION / OPEN)

**One valid logistics path among others.** A cycler + HLT can deliver equipment and support a lean mining outpost on either or both moons (survey first; hollowing not required), followed by a separate orbital depot and later station/surface development as resources and capacity allow. There is no assumed Luna-pattern script for either moon and no requirement to develop both. Ranking depends on Mars-specific objectives, technology, resource surveys, transport capacity, and the wider system state.

* **Compact L1 magnetic shield station (~1–2 MW class).** Early / pre-settlement option: deploy a magnetic dipole station at Mars–Sun L1 before high-throughput atmospheric modification. Primary effect — deflects solar wind, creates protective magnetosheath over the planet, halts atmospheric stripping.
* **Modular octagonal CNT panel array at the same L1 location** (mid-to-late phase). Later option that can serve dual roles: local power generation for station systems + light reflection / concentration toward the surface. The frame is a standard 100 m class octagonal CNT structure with interchangeable PV or reflector infill and optional embedded solar-wind H₂ capture mesh. Panel geometry, ratios, and specific design parameters are **DIRECTION / design candidate**, not locked.

---

## Reusable orbital-body conversion reference

The Mars options above are one application of a broader, cross-system design space. The maintained [Orbital Body Conversion and Positioning Options](orbital_body_conversion_and_positioning_options.md) page separates host-body selection, acquisition/positioning, physical conversion, and final facility role. It preserves the historical converted-rock station, propellant-depot, and larger staging-hub concepts without treating their original Tug assumptions, body counts, dimensions, performance figures, or scenario-specific settings as universal.

Use that page when evaluating whether a body should be developed in place, relocated as a suitable smaller object, prepared through staged precursor work, or considered for a distinct Atlas-led whole-moon architecture. The conversion facility may remain a useful option even when its original relocation method is no longer suitable. These concepts may be adapted to other planets and systems, but each target requires its own survey and engineering assessment.

---

## Venus Option Set

Venus follows an orbital-first and atmospheric-industrial development pattern. It has no useful native large moon in the Phobos/Deimos class in the current design framing. Its industrial network is based on cloud cities / high-altitude platforms, orbital facilities, atmospheric processing, and imported asteroid material. The initial two stations are an establishment foothold, not a fixed final network size.

The Venus options are not limited to creating artificial moons:

1. **Conventional orbital assembly / module import**  
   Assemble stations and depots from delivered modules. This avoids dependence on a suitable asteroid host body, at the cost of delivered structural mass and construction logistics.

2. **Imported asteroid feedstock**  
   Bring suitable asteroids into the Venusian industrial system for processing into useful materials and products. The asteroid is a material source; it does not have to become a permanent station shell.

3. **Small-body relocation and conversion**  
   A suitable smaller asteroid may be relocated by an Asteroid Relocation Tug operating within its actual capability, then assessed and converted into a station shell, depot, storage node, or industrial platform. This preserves a possible role for the Mk1 Tug without reviving the frozen Phobos/Deimos-sized target claims or treating historical performance figures as validated.

4. **In-place development**  
   If a suitable body is already in a useful orbit or can be accessed without major relocation, assess and develop it in place. No specific Venusian host body or orbit is established by this option.

5. **Cloud-city and orbital network expansion**  
   Add atmospheric platforms and conventional orbital facilities as production, storage, traffic, maintenance, and customer needs justify them. A fixed artificial-moon network is not a prerequisite for Venus's industrial role.

The frozen Tug documents' **Venus Artificial Moon Network**—a first Phobos/Deimos-sized asteroid followed by a three-to-five-body network—is retained as a historical facility-network concept only. Its target masses, mission durations, fuel, costs, ROI, and depot capacities are not validated specifications or current Tug capabilities. The useful facility functions (processing, storage, crew support, logistics, research) may be provided by other facility types or distributed across the Venusian network.

Atlas is not an automatic replacement for the old Venus Tug concept. Atlas is a separate exploratory whole-moon relocation architecture; Venus's current design does not identify a suitable large target body or require such a relocation.

Venus industrial development does not depend on surface mines, surface factories, or routine surface access. Its atmospheric and orbital facilities, imported solid feedstock, and logistics links are the intended foundation. For the maintained overview and source caveats, see [Venus Industrial Development Options](venus_industrial_development_options.md).

**Targets at Venus** are ordinary industrial infrastructure (orbital propellant/volatile depot, staging / manufacturing station, mass-driver support, etc.). These are **not** Artificial Wormhole Stations (AWS). AWS is a separate, later-gated system.

---

## Craft role summary

| Craft | Role in construction options |
|-------|------------------------------|
| **Cycler** | Reusable interplanetary delivery vehicle; may temporarily carry/stage mining or construction gear and transfer units to a depot/station. It is not a permanent station. |
| **HLT / Mk-I support craft** | Move equipment from cycler to surface or small body; **in-place work only** — does not reposition Phobos/Deimos-class bodies. |
| **Asteroid relocation tug** | Capture and relocate suitable bodies within its class limits; Mk1 can move smaller asteroids but not Phobos/Deimos. Its own slag engines can use hollowing waste as reaction mass; hybrid propulsion is possible. Later marks may expand relocation capability. |
| **Atlas Moon Mover** | Much larger vehicle intended to move bodies beyond tug capability, with Phobos and Deimos as intended applications; architecture remains under design. |
| **Depot / station** | Permanent nodes; receive transferred gear; depot especially important for cycler refueling once seeded. |

---

### Enclosure and excavation choices (reusable principles, applied by site)

Where a Mars settlement requires a protected operating volume, the following enclosure approaches may be evaluated. These are reusable engineering principles, not a claim that Mars should copy the lunar mission:

1. Adapt a suitable natural subsurface void, if survey identifies one.
2. Enclose a suitable surface feature, such as a valley or crater, using engineered structures.
3. Develop a usable void progressively through mining and excavation, then reinforce, stabilize, seal, and fit it out as appropriate.
4. Combine these approaches where an initial protected worksite can support later excavation and expansion.

The AI Manager's site and method scoring should consider usable volume and geometry, geological/structural stability, excavation yield and by-product value, reinforcement and sealing requirements, access and material-handling routes, environmental protection, construction energy and time, and whether the excavation can serve both production and settlement needs. The existence of a cavity must not be treated as proof that it is suitable for occupancy.

## Mars Development Scoring: Alternatives and Trade-offs

The AI Manager should compare the following as selectable and combinable development options, not as mutually exclusive hard-coded plans:

- **Mars-specific outposts:** assess Phobos, Deimos, Mars orbit, and surface footholds independently. Reuse suitable lunar capabilities where useful, but derive the mission, package, and sequence from Mars-specific objectives and survey results.
- **Hollowed-moon facilities:** hollow a moon and install suitable equipment, storage, habitation, or industrial facilities within it. This may complement a surface/outpost operation rather than replace it.
- **Moon-sourced orbital construction:** harvest local material and use it to construct separate orbital stations, depots, or other infrastructure.
- **Hybrid moon and orbital development:** retain mining/outpost operations on a moon while also building separate orbital infrastructure from its output.
- **Tug-supported small-body infrastructure:** relocate only asteroids within the Tug's actual validated capability envelope for station shells, depots, or other infrastructure. Do not use Phobos or Deimos as size analogies for Tug targets.
- **Atlas large-body movement:** retain as a later strategic option if relocating a body has sufficient value and Atlas can be engineered and supported. This is not needed to establish either initial moon outpost; target-installed propulsion is only one exploratory design approach.

Scoring should account for at least: expected accessible resource yield; survey confidence and resource uncertainty; settlement and industrial equipment mass; construction time and throughput; crew-support and safety requirements; transport capacity, launch/transfer costs, and propellant availability; power and maintenance; expected output to orbital construction; benefits of shared infrastructure versus duplicated infrastructure; opportunity cost of developing the second moon; strategic value of keeping a moon in its natural orbit; and the technology/engineering readiness of any relocation option.

The AI Manager may select a mixed strategy—for example, a robotic survey and lean outpost at one selected location, a separate orbital depot, and later industrial or protected-volume development where the evidence supports it. A score is a decision aid based on current conditions and objectives, not a guarantee that one option is universally best. Exact weights, thresholds, uncertainty treatment, and scoring implementation remain OPEN.

---

## Generic Decision Inputs for the AI Manager

When choosing among options the AI Manager weighs at least:

- Survey results (ice/volatiles vs dry rock; structural feedstock)
- Available local orbital mass vs surface mass
- Fuel production rate, storage, and whether the depot is seeded
- Current craft class and specific available tug mark (cycler only, Mk1, or later class)
- Current settlement/system Technology Level, researched unlocks, and available blueprint Mk generations
- Existing industrial nodes (can they feed an L1-style assembly pattern?)
- Timeline pressure and CapEx
- Whether a magnetosphere or other progressive infrastructure is also being scored in the same window

The same first-principles scoring travels outside Sol. Different systems will present different inventories of moons, small bodies, and tech generation; the option set stays the same, the ranking changes.

---

## Open Questions / Future Work

- Exact data structures for scoring material source + fuel cost + craft class together.
- Compare non-slag station-keeping for lean outposts with the proposed in-place conversion path using station-mounted slag drives.
- Whether slag drives on a converted moon-station can provide only station-keeping or also controlled, very gradual orbital adjustment; determine feasible thrust, timescale, propellant supply, power, and safety constraints.
- Thresholds at which the AI Manager prefers small-body relocation (tug) over lean cycler + outpost or pure orbital assemble.
- Parameterization of the same options for moonless vs moon-rich targets beyond Sol.
- Numeric propellant seed sizes and cycler multi-trip cadence for the lean Mars path (remain OPEN; do not invent).
- Whether an orbital-ring / spinning-habitat class is ever promoted beyond OPEN for Mars or other low-g worlds, and what capacity thresholds the AI Manager would use.

All numerical values remain **OPEN** unless marked ESTABLISHED INTENT elsewhere.


## Cyclers as temporary footholds, not permanent stations (2026-12-04)

Cyclers are reusable transportation vehicles and are never intended as permanent infrastructure. Early in a buildout they can bring equipment and sometimes provide a temporary staging location or foothold—for example, parking near Phobos or Deimos while mining operations are established, or temporarily supporting a Venus bootstrap experiment. A cycler may carry construction equipment or serve as a mobile work platform, but permanent stations and depots remain separate infrastructure assets. The AI Manager may evaluate this temporary use against direct station import, asteroid conversion, and other options.
