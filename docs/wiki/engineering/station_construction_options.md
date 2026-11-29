# Station Construction Options

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-14  
> *Audit Summary:* Not yet verified against code. Only points marked ESTABLISHED INTENT were stated by the owner.

**Status**: DIRECTION / OPEN (Sol bootstrap ESTABLISHED)  
**Last Updated**: 2026-11-14  
**Related**: [artificial_magnetosphere.md](../infrastructure/artificial_magnetosphere.md), [terraforming_options.md](../infrastructure/terraforming_options.md), [propulsion_and_heavy_tug_economy.md](../infrastructure/propulsion_and_heavy_tug_economy.md), [settlement_progression_and_footholds.md](../player/settlement_progression_and_footholds.md), [settlement_ownership_and_governance.md](../player/settlement_ownership_and_governance.md), surface habitat and power pages, AI Manager economic loops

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
8. **Craft roles and scale limits stay distinct.** Cyclers use various drives and can act as mobile construction bases. The Asteroid Relocation Tug is a separate space-only platform for smaller-object relocation within its demonstrated capability. Its original mission intent included Phobos and Deimos, but the surviving design does not substantiate whole-moon relocation. Whole-moon relocation is assigned to the Atlas seed/construction platform; do not assume a later Tug Mk2/Mk3 takes over that role.
9. Early controlled-Sol runs and missions_v2 / profile rake testing exercise the option set; they do not lock a single sequence beyond the required Sol bootstrap.
10. **Atlas-led moon relocation is a separate platform and infrastructure mission.** Atlas is the working moon-relocation seed platform, not a tug expected to carry and operate the entire moon-moving engine. It establishes construction, processing, power, and installation capability at the target moon; the propulsion system is built into and integrated with the moon itself. The moon then serves as the long-duration propulsion platform. Exact embedded-engine arrangement, thrust distribution, power architecture, propellant handling, construction sequence, and performance remain OPEN.

---

## Atlas Moon-Relocation Seed Platform — ESTABLISHED WORKING DIRECTION (2026-11-28)

The Asteroid Relocation Tug and Atlas have distinct mission roles. The surviving Tug design and its current implementation do not substantiate the capability to relocate Phobos or Deimos as whole moons. The original Tug mission intent included those moons, but that intent must not be confused with demonstrated capability in the surviving Tug design. The Tug remains the smaller-object relocation platform within its actual class limits.

**Atlas is the working platform for whole-moon relocation.** Atlas is treated as a seed/construction craft: it travels to the target moon, anchors and prepares the site, hollows and processes local material as required, and establishes the equipment and industrial capability needed to construct the moon's propulsion system. Atlas does not carry a single complete engine sized to move the entire moon.

The current direction is to **build propulsion engines directly into and integrate them with the moon**. The moon itself becomes the long-duration propulsion platform. Depending on engineering, this may involve multiple embedded or structurally integrated engine installations, supported by distributed power, propellant/reaction-mass processing, thermal management, controls, and thrust-vector coordination. This supersedes the earlier loose framing of independent surface propulsion modules as a Tug operating mode; those modules belong to the Atlas-led moon construction concept, not to the Asteroid Relocation Tug's fit.

The seed platform's purpose is to deliver and operate the construction capability. The moon-integrated propulsion system performs the sustained relocation burn after installation and commissioning. This is a working architecture direction, not a completed engineering specification.

| Body | Reference mass |
|---|---:|
| Phobos | 1.0659 × 10¹⁶ kg |
| Deimos | 1.4762 × 10¹⁵ kg |

Objects around 10¹⁰ kg (10 million tonnes) are small asteroids (roughly 200 m across), not Phobos-sized bodies. Do not use the 10¹⁰ kg tug decision threshold as a proxy for either Martian moon.

**OPEN engineering work:** Atlas hull/chassis and landing/anchoring arrangement; excavation and structural preparation; engine type and count; embedded versus structurally attached geometry; thrust magnitude and vectoring; power generation and distribution; reaction-mass source, processing, and feed; thermal rejection; control/communications; construction time and materials; staged commissioning and safety; total relocation duration and orbital objective. No thrust, power, engine count, or mission duration is established by this direction.

---
 
## Earth–Moon Reference Pattern (required Sol bootstrap)

Earth / L1 is the **required origin-system bootstrap**, not merely a preferred exception.

- Humans begin on the surface of the home world. The first orbital presence must be built by leaving that surface.
- **Required sequence (ESTABLISHED; owner-confirmed 2026-11-21):** establish the **Luna foothold**, then the **L1 Depot**, then the **second depot near LEO**, and then the **main station / shipyard infrastructure**. Luna supplies bulk industrial output; specialized and high-tech imports continue to come from Earth as needed. These open the wider system.
- **Only realistic construction path once Luna is available:** Luna sources and builds → feeds Earth–Moon L1.
- Earth does not yet possess asteroid-moving tugs. Asteroid-relocation options therefore require the L1 presence to exist first (so tugs and supporting industry can be built and operated from L1).
- Building large shipyards in LEO and lifting the bulk of mass from Earth is possible in principle but is not cost-effective once the Luna → L1 pattern is available. It is treated as an inferior option.

Outside the origin system the preferred pattern flips: start with orbital presence when possible, then feed surface activity from orbit. Station and depot *functions* remain necessary as infrastructure expands; their physical arrangement, scale, and construction style stay open to local conditions.

---

## Mars Option Set

Mars follows the default **orbital-first** pattern (unlike Earth). Phobos and Deimos are available low-gravity orbital sources. **No single path is correct.** The AI Manager scores local mass, fuel, craft class, survey results, and timeline, then chooses (or mixes) options.

### Settlement-script and testing baseline: apply the Luna pattern to both moons

For the Mars settlement script and initial development/testing, reuse the established Luna settlement pattern on **both Phobos and Deimos**. Treat them as two separate moon outposts using the same reusable settlement logic, rather than inventing a Mars-only settlement sequence. This is the implementation and test baseline, not a permanent rule that the live AI Manager must always develop both moons in the same way or at the same time.

- Instantiate the Luna-pattern settlement/outpost independently for Phobos and Deimos, with each moon's actual survey, resource inventory, environment, available sites, and local constraints supplied as inputs.
- **Site selection must include an enclosure strategy**, not just a mining target. Survey for a suitable natural subsurface void (including a lava tube where one exists), or a surface feature such as a valley or crater that can be enclosed with constructed structures.
- **Mining may create the settlement void over time.** Excavation associated with resource extraction may produce a usable cavity that can be progressively reinforced, stabilized, sealed, and fitted out for protected operations. The cavity is not automatically safe or habitable: geometry, structural integrity, regolith/rock behavior, radiation and thermal conditions, access, sealing, and life-support requirements must be assessed.
- The AI Manager should compare adapting a natural enclosure, constructing an enclosure over/within a terrain feature, and developing an excavation-created void. A site may also use a combination, such as an initial surface-protected worksite followed by expansion into a mined cavity.
- Exercise the same core settlement progression and reusable infrastructure logic on both bodies; do not assume their resources or operating conditions are identical.
- The test harness may run both outposts to verify that the Luna pattern is reusable across two bodies. The live AI Manager remains free to choose one first, develop both concurrently, develop them sequentially, or defer one according to its scoring.
- Keep orbital depots and stations as separate infrastructure choices. A moon outpost does not automatically become a depot or station, and early development does not require hollowing or relocation.
- Cycler/HLT delivery, imported propellant seeding, and later local production remain logistics options to be tested against available craft, inventories, and infrastructure.

This baseline deliberately reuses the Luna pattern to reduce duplicated settlement logic and provide a consistent test case. It does not lock the Mars system to a one-moon bootstrap, nor does it make Atlas a prerequisite.

**Not required by the baseline:** hollowing either moon into a station/depot, relocating either moon, or installing moon-integrated propulsion. Those remain separate AI Manager options.

**Dry moon:** structural feedstock may still be valid early; propellant stays imported (or from another known source) until a deliberate later path (e.g. fusion-tier industry + slag on a tug-class hollow program, or Mars surface volatiles) is chosen. Fusion itself has material needs; do not collapse “dry ⇒ slag drives” into one step.

### Other options the AI Manager may score

1. **Pure orbital assemble**  
   Deliver modules to Mars orbit and assemble station/depot with little or no moon work. Faster structure possible; weaker local-mass story.

2. **Import complete (or major) stations from L1 → assemble in Martian orbit**  
   Use existing L1 industry to build station units, ship them, final assembly at Mars. High import mass and fuel/time cost; useful bootstrap or parallel top-up when local feed is slow.

3. **Heavier in-place work on a moon**  
   Hollow and fit out a moon as station/depot in natural orbit (still no relocation under Mk-I). Different intent from lean mining outpost; more mass and time.

4. **Small-asteroid capture → hollow → station**  
   Requires an asteroid relocation tug. The Mk1 tug can relocate suitable smaller asteroids; for example, a suitable belt asteroid may be moved to Venus and converted into a station shell or structural foundation. The slag-engine / hollowing loop belongs to the tug's own relocation operations. Do not infer that Mk1 can relocate Phobos or Deimos.

5. **Atlas-led moon-integrated propulsion**  
   Use Atlas as a seed/construction platform to prepare the target moon and build propulsion engines directly into and integrate them with the moon. The moon becomes the long-duration propulsion platform; Atlas establishes and commissions the infrastructure rather than carrying the complete moon-moving engine. Engine layout, power, reaction mass, thrust, and construction details remain OPEN.

6. **Atlas whole-moon relocation mission**  
   Atlas is the current working direction for relocating Phobos or Deimos. This is distinct from the Tug's smaller-object mission and is not a claim that the Tug's Mk1/Mk2/Mk3 progression can move either moon. Atlas and its moon-integrated propulsion infrastructure require substantial redesign and engineering validation.

7. **One-moon versus two-moon development**  
   Score developing Phobos first, Deimos first, both in parallel, or one after the other. The settlement-script test baseline exercises the Luna pattern on both moons, but the live AI Manager may choose a different order or leave one undeveloped when resource, transport, cost, risk, or strategic conditions favor that result. Additional cyclers are another capacity option, not an automatic requirement.

8. **Surface-first**  
   Usually scores poorly against orbital-first default; only when orbital options are blocked or clearly worse.

9. **Orbital ring / spinning habitat (advanced, OPEN)**  
   Large equatorial orbital ring or spinning habitat providing Earth-normal (~1g) living volume and tethered surface access while planetary terraforming is incomplete. Staging, shipyard, and industrial roles possible. Requires high industrial capacity, structural mass, and power; scored only when tech and materials allow. Not part of the early lean path.

Magnetosphere / L1 shield construction remains **independent** of moon relocation or moon-as-station choices (see [artificial_magnetosphere.md](../infrastructure/artificial_magnetosphere.md)). High-throughput atmospheric injection cares that a shield is active; it does not require Phobos or Deimos to be moved.

### Mars L1 infrastructure sub-options (DIRECTION / OPEN)

**One valid logistics path among others.** A cycler + HLT can deliver equipment and support a lean mining outpost on either or both moons (survey first; hollowing not required), followed by a separate orbital depot and later station/surface development as resources and capacity allow. The settlement-script/testing baseline reuses the Luna pattern on both moons; the live AI Manager scores whether to develop one first, both in parallel, or sequentially. Ranking depends on technology, resource surveys, transport capacity, and the wider system state.

* **Compact L1 magnetic shield station (~1–2 MW class).** Early / pre-settlement option: deploy a magnetic dipole station at Mars–Sun L1 before high-throughput atmospheric modification. Primary effect — deflects solar wind, creates protective magnetosheath over the planet, halts atmospheric stripping.
* **Modular octagonal CNT panel array at the same L1 location** (mid-to-late phase). Later option that can serve dual roles: local power generation for station systems + light reflection / concentration toward the surface. The frame is a standard 100 m class octagonal CNT structure with interchangeable PV or reflector infill and optional embedded solar-wind H₂ capture mesh. Panel geometry, ratios, and specific design parameters are **DIRECTION / design candidate**, not locked.

---

## Venus Option Set

Venus also follows the default **orbital-first** pattern. It has no useful native large moons in the Phobos/Deimos class, so options collapse to:

1. **Local orbital / small-body relocation + hollow + fit-out**  
   Bring a suitable small body (tug class required for relocation), convert it, and use it as structural core or platform for depot and station. The Mk1 tug's viable relocation scope includes suitable smaller asteroids; a Venus station shell is one example. This does not imply Mk1 can relocate a major moon.

2. **Pure orbital assemble / module import**  
   Build from delivered modules when no suitable body is available or tug capacity is lacking.

3. **Surface-to-orbit once local industry exists**  
   Higher energy cost (gravity well); used after (or in support of) the orbital layer, not as the primary bootstrap.

**Targets at Venus** are ordinary industrial infrastructure (orbital propellant/volatile depot, staging / manufacturing station, mass-driver support, etc.). These are **not** Artificial Wormhole Stations (AWS). AWS is a separate, later-gated system.

---

## Craft role summary

| Craft | Role in construction options |
|-------|------------------------------|
| **Cycler** | Interplanetary delivery; mobile construction base; various drives (not slag-only). Configs (e.g. Mars Constructor) carry mining/construction gear and can transfer units to depot/station. |
| **HLT / Mk-I support craft** | Move equipment from cycler to surface or small body; **in-place work only** — does not reposition Phobos/Deimos-class bodies. |
| **Asteroid relocation tug** | Capture and relocate suitable bodies within its class limits; Mk1 can move smaller asteroids but not Phobos/Deimos. Its own slag engines can use hollowing waste as reaction mass; hybrid propulsion is possible. Later marks may expand relocation capability. |
| **Atlas seed platform + moon-integrated propulsion** | Prepares the target moon and establishes engines and supporting infrastructure built directly into/integrated with the moon; the moon performs the long-duration relocation burn. |
| **Depot / station** | Permanent nodes; receive transferred gear; depot especially important for cycler refueling once seeded. |

---

### Enclosure and excavation choices within the Luna-pattern baseline

The reusable Luna settlement pattern should treat the protected operating volume as a site-dependent choice:

1. Adapt a suitable natural subsurface void, if survey identifies one.
2. Enclose a suitable surface feature, such as a valley or crater, using engineered structures.
3. Develop a usable void progressively through mining and excavation, then reinforce, stabilize, seal, and fit it out as appropriate.
4. Combine these approaches where an initial protected worksite can support later excavation and expansion.

The AI Manager's site and method scoring should consider usable volume and geometry, geological/structural stability, excavation yield and by-product value, reinforcement and sealing requirements, access and material-handling routes, environmental protection, construction energy and time, and whether the excavation can serve both production and settlement needs. The existence of a cavity must not be treated as proof that it is suitable for occupancy.

## Mars Development Scoring: Alternatives and Trade-offs

The AI Manager should compare the following as selectable and combinable development options, not as mutually exclusive hard-coded plans:

- **Luna-pattern outposts:** establish one or both moon settlements using the reusable Luna settlement pattern. Score Phobos and Deimos separately; the same pattern does not imply identical local resources or results.
- **Hollowed-moon facilities:** hollow a moon and install suitable equipment, storage, habitation, or industrial facilities within it. This may complement a surface/outpost operation rather than replace it.
- **Moon-sourced orbital construction:** harvest local material and use it to construct separate orbital stations, depots, or other infrastructure.
- **Hybrid moon and orbital development:** retain mining/outpost operations on a moon while also building separate orbital infrastructure from its output.
- **Tug-supported small-body infrastructure:** relocate only asteroids within the Tug's actual validated capability envelope for station shells, depots, or other infrastructure. Do not use Phobos or Deimos as size analogies for Tug targets.
- **Atlas-led whole-moon relocation:** retain as a later strategic option if relocating a moon has sufficient value and Atlas plus moon-integrated propulsion can be engineered and supported. This is not needed to establish either initial moon outpost.

Scoring should account for at least: expected accessible resource yield; survey confidence and resource uncertainty; settlement and industrial equipment mass; construction time and throughput; crew-support and safety requirements; transport capacity, launch/transfer costs, and propellant availability; power and maintenance; expected output to orbital construction; benefits of shared infrastructure versus duplicated infrastructure; opportunity cost of developing the second moon; strategic value of keeping a moon in its natural orbit; and the technology/engineering readiness of any relocation option.

The AI Manager may select a mixed strategy—for example, a Luna-pattern mining outpost on each moon, hollowed facilities on only one, and a separate orbital depot built from whichever moon has the stronger industrial feedstock. A score is a decision aid based on current conditions and objectives, not a guarantee that one option is universally best. Exact weights, thresholds, uncertainty treatment, and scoring implementation remain OPEN.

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
- How non-slag station-keeping is modeled for early lean outposts on natural moon orbits.
- Thresholds at which the AI Manager prefers small-body relocation (tug) over lean cycler + outpost or pure orbital assemble.
- Parameterization of the same options for moonless vs moon-rich targets beyond Sol.
- Numeric propellant seed sizes and cycler multi-trip cadence for the lean Mars path (remain OPEN; do not invent).
- Whether an orbital-ring / spinning-habitat class is ever promoted beyond OPEN for Mars or other low-g worlds, and what capacity thresholds the AI Manager would use.

All numerical values remain **OPEN** unless marked ESTABLISHED INTENT elsewhere.
