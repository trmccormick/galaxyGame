# Orbital Body Conversion and Positioning Options

> **Status:** EXPLORATORY DESIGN REFERENCE — OPTIONS, NOT A LOCKED ARCHITECTURE  
> **Scope:** Reusable approaches for developing natural or captured small bodies into orbital infrastructure, and for positioning those bodies where useful.  
> **Source boundary:** This page harvests concepts from frozen architecture references and reviewed historical mission packages. Source claims, current design direction, and possible adaptations are kept distinct.

## Purpose

GalaxyGame's pre-player development may need orbital infrastructure in systems with very different natural bodies, resource inventories, orbital layouts, technology levels, and industrial starting conditions. A converted asteroid or moon can provide local structure, shielding, storage, work volume, or a specialized operating site. In other cases, a conventional assembled station, an in-place facility, or no converted body at all may be the better answer.

This page preserves a **catalog of approaches** for future comparison. Recording an approach does not approve it, make it a required AI Manager behavior, or establish that its historical performance claims are valid. A preferred option today may change when surveys, research, economics, technology, or a specific pre-player problem changes.

The concepts are not limited to Mars. A design first explored for Mars, Venus, Luna, or a moonless test system may suggest a pattern for another planet or star system, but transferability must be evaluated against that target's actual conditions.

## Keep four decisions separate

A common problem in the historical material is that body selection, relocation, conversion, and final facility purpose are sometimes treated as one fixed package. They are separate decisions:

1. **Host-body selection:** Use a natural moon, a captured asteroid, another small body, or no natural body.
2. **Acquisition and positioning:** Work with a body already in a useful orbit, develop it in place, relocate a smaller object with a suitable tug, or investigate a larger-body method such as Atlas.
3. **Physical conversion:** Hollow, reinforce, seal, pressurize, install utilities, or use only selected portions of the body. Full hollowing is not implied.
4. **Facility role and scale:** Fit the body as a propellant depot, storage node, crew outpost, industrial/research hub, traffic staging facility, or a combination.

A facility-conversion concept can remain useful even when its original tug-based relocation method is no longer suitable. Likewise, a body may be useful without being relocated or fully hollowed.

## Conversion and facility concepts

### 1. Converted rock station — general pattern

The frozen `CONVERTED_ROCK_STATIONS.md` describes hollowing asteroids or small moons and reinforcing them for depots, habitats, or logistics hubs. Its rationale is to use local mass for shielding and structural support while reducing imported structural material.

Historical elements include:
- internal I-beam or other structural reinforcement, printed or assembled from local material;
- use of natural surrounding mass for radiation shielding;
- conversion of the interior into usable work, storage, or habitation volume;
- a low-complexity **dumb depot** with minimal automation and maintenance;
- a more specialized **EM harvesting rig** concept.

The same source associates hollowing waste with station maneuvering and discusses Trojan/L3 placement. Those are historical proposals, not established universal capabilities or placement rules. In particular, a converted station does not automatically have the mass, orbit, power, or function needed to act as a wormhole counterbalance.

### 2. Orbital propellant depot

The reviewed `asteroid_conversion_orbital_depot` package describes a comparatively focused facility:
- robotic assessment and access;
- interior excavation and reinforcement;
- installation of utilities and power;
- cryogenic tank modules and storage;
- automated controls, pumps, and high-flow refueling interfaces;
- operational testing before the depot enters service.

Its useful design distinction is the **depot function**, not the original body-moving method. The historical profile allowed direct access as an alternative to tug relocation, while its relocation task list still described tug-assisted operations. This supports keeping depot conversion separate from acquisition and positioning.

Potential adaptations include an asteroid already in a useful orbit, an existing moon developed in place, a relocated small body, or a different host body in another planetary system. The required tankage, thermal control, power, transfer rate, inventory, and maintenance model must be sized for the actual route and customers; archived quantities and schedules are not validated specifications.

### 3. Planetary staging and industrial hub

The separate `asteroid_conversion_planetary_staging_hub` package describes a much larger facility than the propellant depot. Its concepts include:
- multiple access points and large converted internal volumes;
- structural reinforcement and industrial utilities;
- manufacturing and research facilities;
- crew and cargo staging;
- mission preparation and orbital traffic management.

This is not automatically a later upgrade of the depot. It has a different scale, purpose, construction burden, operating demand, and potential customer base. A system might need a staging hub without needing a large propellant depot, or it might only need a small depot and never justify the larger facility.

The package's Venus-oriented assumptions—including its solar-power target, crew capacity, and industrial scale—are source-specific scenario values. They are not Mars requirements or universal design targets. Its original profile explicitly depended on heavy-tug relocation; the facility concept can still be examined independently of that historical acquisition assumption.

## Body acquisition and positioning options

These approaches should be evaluated independently from the final facility role.

### A. Develop a body in its existing orbit

If a moon or asteroid is already in a useful orbit, it may be assessed and converted in place. This avoids the cost, risk, and time of changing its orbit. It may still require local access, excavation, structural work, utility installation, and orbital station-keeping.

A body that is naturally present is not automatically suitable. Its orbit, spin, structure, composition, accessibility, and relationship to the intended logistics network still need assessment.

### B. Relocate a suitable smaller body with an Asteroid Relocation Tug

The frozen Tug documents describe a capture-and-relocation craft using grapples, transit propulsion, object monitoring, orbital insertion, and refit. Current active design guidance distinguishes this smaller-object role from whole-moon relocation: the surviving Tug design does not substantiate moving Phobos or Deimos as whole moons. Mk1 is limited to suitable smaller asteroids; later marks are not assumed to inherit Atlas's moon-moving role.

The old Tug material contains conflicting or obsolete claims, including a mass threshold that labels approximately (10^{10}) kg objects as Phobos-sized, and historical examples that assign Phobos/Deimos-scale work to the Tug. Those claims must not override the corrected reference masses or current craft-role boundary. Do not use the old mission duration, fuel, cost, ROI, mass thresholds, or technology progression as validated performance data.

A small-body relocation option may be useful where the target is within the actual craft's capability and the destination offers a clear benefit. For Mars, one candidate path reuses the small-body relocation option already present in the Venus deployment set: identify appropriately sized asteroids, use the Mk1 Tug to move them into useful Mars orbits, and then hollow, reinforce, and convert them into station/depot infrastructure. This is an existing cross-world approach adapted to Mars, not a new Mars-specific capability. This differs from converting Phobos or Deimos in place and from using Atlas to relocate an entire moon. No particular target body, mass range, destination orbit, or transfer profile has been selected. Target suitability, composition, structural integrity, capture/anchoring, relocation energy, orbital insertion, and conversion economics require assessment.

### C. Atlas Moon Mover — large-body movement (DESIGN OPEN)

Atlas is the much larger Moon Mover intended to move bodies beyond conventional tug capability. Phobos and Deimos are intended applications, but neither a deployment schedule nor a decision to move either or both is established. Atlas is not a Tug operating mode and is not simply a larger Tug; it is a distinct large-body movement vehicle that remains under design.

Earlier concepts in which Atlas prepares a target and establishes propulsion infrastructure integrated directly into the moon remain exploratory engineering approaches. They are not a finalized Atlas architecture or a settled requirement. Vehicle architecture, propulsion, target interface, anchoring, power, reaction-mass processing/feed, thermal management, thrust vectoring, construction/commissioning, relocation objective, and economics remain open.

### C1. In-place moon conversion with station-mounted slag drives — OPEN PROPOSAL

For a large natural moon such as Phobos or Deimos, whole-body relocation is not the only way to make use of hollowing and slag propulsion. A separate proposal is to **convert the moon in its existing orbit**:

1. Survey the body and select a suitable site and conversion scale.
2. Excavate usable internal volume and process suitable excavated material.
3. Retain and manage suitable slag as reaction mass.
4. Install propulsion units on the converted station/body, rather than relying on the current Mk1 Tug to move the whole moon.
5. Use the installed drives for station-keeping and, if the propulsion and orbital mechanics support it, potentially make very gradual, controlled orbital adjustments over long periods.

This approach could turn the moon itself into a depot, industrial station, or other infrastructure while avoiding an initial whole-moon transfer. The orbital-adjustment aspect is a proposal, not a demonstrated capability or a commitment to move either moon. Station-keeping and changing the orbit are different requirements and must be analyzed separately.

Open engineering questions include excavation and processing throughput; slag composition, handling, storage and feed characteristics; drive architecture, power and thrust; mass flow and achievable acceleration; attitude control and structural loads; orbital perturbations and navigation; collision/debris and long-term orbital safety; and whether any desired orbit change is worth its timescale and risk. No propulsion performance, schedule, or mission requirement is established here.

This proposal is distinct from:
- a **lean mining outpost**, which may extract and process resources without converting the whole moon;
- **whole-body relocation**, which the current Tug Mk1 cannot perform for Phobos or Deimos and would require a separate higher-capability architecture;
- **separate orbital assembly**, which builds a station without converting the moon.

The owner's current preference is in-place conversion of Phobos and/or Deimos, but this may exceed the available technology level or be impractical given the moons' size. This is a feasibility concern, not a final rejection. The Luna-pattern local-construction path and the Mk1 Tug relocation/conversion of suitably sized smaller asteroids are alternatives. Atlas whole-moon relocation and independent orbital assembly also remain options. No Phobos/Deimos or Mars orbital development path has been selected; options may be combined or pursued differently for each moon as surveys and missions_v2 planning clarify requirements.

### D. Staged mining and reaction-mass preparation

The historical `asteroid_relocation_phobos_demois_task_v2.json` records two exploratory alternatives:
- `tug_only`: the tug performs mining and processing itself to produce slag for propulsion;
- `cycler_first`: a precursor/cycler stages mining and processing equipment and stockpiles slag before the tug arrives.

The task's AI Manager comparison criteria include target mass, delta-v, mining and processing rates, and mission duration. Its stated asteroid-task parameters (including (10^{10})–(10^{11}) kg, 500 m/s, and a 365-day maximum) are exploratory task inputs, not validated Phobos/Deimos data or Atlas performance specifications.

The staged preparation idea may be worth comparing with other construction or propulsion architectures. Adapting it to Atlas or moon-integrated propulsion is a separate question; it is not established by the original Tug task.

### E. Conventional orbital assembly or imported infrastructure

A system may instead assemble a station from delivered modules, import a complete or partial facility, or use a cycler as a mobile construction base. For Mars, the owner also retains a standing fallback that reuses the Venus option of importing station facilities, adapted to the Mars supply network: bulk components manufactured on Luna and high-technology/specialized parts supplied by Earth. This avoids depending on successful moon conversion or Mars-side fabrication, but is expected to be more expensive; no comparative cost or transport-mass estimate has been established. These alternatives can be slower or more transport-intensive than local-body conversion, but may be preferable where no suitable body exists, conversion is unsafe, or early infrastructure is needed before local industry can operate.

The active [Station Construction Options](station_construction_options.md) page retains conventional orbital assembly, imports, and other Mars-specific alternatives for comparison.

## Cross-system adaptation

The reusable pattern is not "move three Phobos-sized asteroids to L1." That is one historical Super-Mars scenario with assumptions that must remain attached to that scenario. Reusable questions and capabilities are broader:

- Is there a natural moon or asteroid already in a useful orbit?
- Is the body's composition, internal structure, and geometry suitable for the intended conversion?
- Would a natural void, partial excavation, or full hollowing be appropriate?
- What shielding, structural reinforcement, sealing, pressure containment, and thermal management are needed?
- Is the desired facility a depot, storage node, crew site, industrial hub, or only a temporary work platform?
- Is relocation worth its propellant, time, risk, and infrastructure burden?
- Which craft or construction method is actually capable of the required mass and maneuver?
- Can a precursor or cycler stage equipment, power, consumables, or reaction mass?
- Does the target system have different radiation, stellar, thermal, orbital, or resource conditions that change the design?
- Can the facility share power, maintenance, transport, communications, and supply infrastructure with other local operations?

A pattern may transfer in part. For example, cryogenic depot operations may be reusable while its host body and orbital position change; a reinforced cavity may be reusable while its original propulsion method is discarded. Do not copy the source system's body count, mass thresholds, orbital destination, power level, crew capacity, economics, or construction schedule without fresh evaluation.

## Pre-player AI Manager evaluation

These are candidate factors for future option comparison, not a finalized scoring formula:

- mission purpose and strategic value of the facility;
- resource composition, quantity, confidence, and extraction rate;
- host-body mass, shape, spin, internal structure, and stability;
- natural orbit and the delta-v / propellant cost of any repositioning;
- craft capability and technology readiness;
- conversion method, structural yield, waste streams, and usable volume;
- power, thermal rejection, cryogenic storage, and maintenance burden;
- robotic versus crewed construction requirements and risk;
- construction duration, logistics throughput, and supply-chain dependencies;
- compatibility with other infrastructure and opportunities for shared use;
- opportunity cost compared with conventional assembly, imports, or another site;
- uncertainty and the value of additional survey or research before commitment.

The AI Manager may select one option, combine compatible options, defer a decision pending more information, or choose not to convert a body. These are design possibilities for the pre-player planner, not claims about current implemented behavior.

## Source boundaries and retained frozen references

The following frozen references were reviewed as historical source material and remain unchanged:
- `docs/architecture/stations/CONVERTED_ROCK_STATIONS.md` — general converted-rock station, hollowing, shielding, dumb-depot, and EM-rig concepts.
- `docs/architecture/asteroid_conversion_logic.md` — historical Rule B conversion ratio, anchor/hollow/pressurize/final-fit outline, and Super-Mars example.
- `docs/architecture/stations/asteroid_relocation_tug.md` — detailed Tug concept, capture/relocation lifecycle, old operating values, and conflicting large-body claims.
- `docs/architecture/stations/asteroid_relocation_tug_guide.md` — Tug construction, mission integration, Mars/Venus patterns, and historical cross-system reuse proposals.
- `docs/architecture/patterns/settlement_patterns.md` — Super-Mars/L1-Depot hybrid scenario and its fixed asteroid count, L1 destination, slag, and economic assumptions.

The historical Rule B 30% hull / 70% remainder split, five-metre crust, 90% propellant-reduction claims, fixed depot capacity/throughput/power/crew values, and historical mission cost/ROI/duration figures are not adopted as universal rules or validated engineering data. The old Tug documents also contain incompatible body-mass and capability claims. The active wiki records the current distinction between smaller-object Tug work and Atlas-led whole-moon relocation; the frozen files are retained for provenance, not used as current authority.

## Related maintained references

- [Station Construction Options](station_construction_options.md) — active option set and Sol bootstrap boundaries.
- [Mars Settlement Development Path](mars_settlement_development_path.md) — optional long-term Sol Mars vision and its exploratory moon / asteroid infrastructure alternatives.
- [Propulsion Classes & Heavy-Tug Economy](../infrastructure/propulsion_and_heavy_tug_economy.md) — current propulsion and craft-role discussion.
- [Sol System Reference](../astronomy/sol_system_reference.md) — current system-level body and infrastructure context.

---

This page is a maintained design reference. It does not create or authorize mission tasks, blueprints, vehicle specifications, code changes, or runtime behavior.


### Low-gravity slag containment and retrieval — OPEN

For a future small-body relocation operation, the staged-mining alternatives above leave one physical/logistics question unresolved: if slag is produced or stockpiled inside a hollowed low-gravity cavity, how is it contained, retrieved, and transferred to the tug's reaction-mass feed? Candidate ideas such as wall-mounted bundles or loose floating material were brainstorm options only; no mechanism is selected. Any future design must cover containment, retrieval/loading, and the difference between temporary staging before departure and permanent depot storage.

This question applies to suitable smaller asteroids within the Asteroid Relocation Tug's actual capability envelope. It does not imply that Tug Mk1 can relocate Phobos or Deimos; those are Atlas-scale intended applications and remain separate design work. The question does not block unrelated buildouts or the first suitable small-body task: a temporary placeholder may be used if explicitly labelled unresolved, but must not silently become the final reusable pattern.
