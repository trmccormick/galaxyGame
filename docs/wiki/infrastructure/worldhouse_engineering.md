---
title: Worldhouse Engineering
category: Infrastructure
status: DESIGN INTENT
last_updated: 2026-12-07
---

# Worldhouse Engineering

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-26
> *Audit Summary:* Owner-confirmed design intent for structure, enclosure, and atmospheric development; operational details not yet verified in code.

> **Status: DESIGN INTENT.** This page consolidates Worldhouse structure, enclosure, incremental construction, and atmospheric-development intent. It is not a code-verification report. Historical engineering details are retained only where they remain compatible with current owner-confirmed direction; unresolved specifications are identified below.

## Relationship to gameplay intent

The owner-confirmed gameplay requirements are maintained separately in [Worldhouse and Settlement Gameplay Intent](worldhouse_settlement_gameplay_intent.md). That page is the authority for the intended settlement loop, flexible Worldhouse purposes and environmental conditions, nested environmental volumes, local industry, autonomy, remote operation, and the Settlement management experience. This engineering page remains focused on structural models, geological-feature integration, construction, pressurization, and dated code-alignment findings. Do not infer that a gameplay capability is implemented merely because a related model or service exists.

## Existing Code Alignment (Repository Inspection)

> **Code inspection, 2026-11-26 — PARTIAL IMPLEMENTATION.** The repository already contains Worldhouse and geological-feature models and related construction/pressurization services. This section records the inspected code shape; it does not imply that every intended Worldhouse workflow is complete or validated end to end.

- `Structures::Worldhouse` inherits from `Structures::BaseStructure`, links to a `CelestialBodies::Features::BaseFeature`, and has many `Structures::WorldhouseSegment` records. It stores segment totals, enclosed-segment count, and coverage percentage, and recalculates overall enclosure progress from enclosed segments.
- `Structures::WorldhouseSegment` has its own construction status (`planned`, `materials_requested`, `under_construction`, `enclosed`, `operational`), construction jobs, and segment components. The covering service schedules jobs against individual coverable segments. This is existing segment-level progress tracking for the Worldhouse enclosure.
- `Structures::BaseStructure` is the shared model for individual structures. It supports settlement membership, a parent `container_structure` and contained structures, and a structure-associated atmosphere. This is the existing model foundation for treating internal facilities as individual structures rather than making them part of one monolithic Worldhouse building.
- Geological features are modeled separately under `CelestialBodies::Features`. The inspected feature models include lava tubes, valleys, and canyons; the Worldhouse links to the natural feature rather than replacing the feature model.
- `CelestialBodies::Features::AdaptedFeature` is a separate record for mutable gameplay/adaptation state associated with a geological feature. It stores the celestial-body association, feature identity (`feature_id` and `feature_type`), a status defaulting to `natural`, and optional adaptation/discovery/settlement references. Its `static_data`, `name`, `coordinates`, and `feature_specific_data` methods resolve the underlying feature through `Lookup::PlanetaryGeologicalFeatureLookupService`. This supports keeping the underlying geological feature description separate from its changing gameplay state; it does not by itself prove that every lifecycle transition or settlement integration is implemented.
- `CelestialBodies::Features::AccessPoint` is a distinct feature model that can optionally belong to a parent `BaseFeature`. It exposes opening type, dimensions, and location from its own static data or the parent's `natural_openings` data (excluding skylights in the fallback lookup), and its `sealed?` predicate reflects the inherited enclosed/pressurized state. This establishes a separate representation for geological openings, not a complete access-point installation workflow or proof of integrated airlock, cargo-lift, or emergency-exit operations.
- Construction code includes `Manufacturing::Construction::SegmentCoveringService` and the shared covering workflow. A lava-tube-specific pressurization service also exists, and the construction documentation describes a broader pressurization service that calculates gas requirements and consumes available gases.

**Important implementation boundaries and inconsistencies found during this inspection:**

- The current `BaseFeature#worldhouse_suitable?` and `convert_to_worldhouse!` path is limited to valleys and canyons, while `Structures::Worldhouse#feature_must_be_suitable` lists valleys, canyons, lava tubes, and excavated cavities. The lava-tube model exposes a `can_pressurize?` check, but the inspected generic conversion path does not currently include it. This means the model's declared suitability and the conversion entry point are not aligned.
- The Worldhouse segment status and aggregate enclosure coverage are represented separately from the individual internal structures. The inspected code establishes a structure model and containment association, but this inspection does not establish that every internal structure's construction progress is fully integrated with Worldhouse environmental readiness or that all intended structures are currently placeable inside a Worldhouse.
- The feature status helpers distinguish `enclosed` and `pressurized`, and `pressurize!` requires an enclosed feature. The lava-tube service contains section-level seal checks and gas-based pressurization logic. However, code inspection alone does not demonstrate that the complete real-time resource-limited atmospheric establishment workflow is fully integrated, nor does it validate the older fixed crew-arrival sequence in frozen documentation.

Relevant inspected files include `galaxy_game/app/models/structures/worldhouse.rb`, `worldhouse_segment.rb`, `base_structure.rb`, `galaxy_game/app/models/celestial_bodies/features/base_feature.rb`, `lava_tube.rb`, `valley.rb`, `canyon.rb`, `galaxy_game/app/services/manufacturing/construction/covering_service.rb`, `segment_covering_service.rb`, and `galaxy_game/app/services/pressurization/lavatube_pressurization_service.rb`.

**Additional pressurization and containment findings — 2026-11-26:**

- `Pressurization::BasePressurizationService` exists as a shared ideal-gas calculation service. It calculates target gas masses from volume, target pressure, temperature, and a selected gas mix; estimates achievable pressure from the limiting available gas; deducts the calculated usage from its in-memory available-gas hash; and reports whether the result passes its current human-breathability checks.
- `Pressurization::StructurePressurizationService` is a separate structure-oriented path. It can source gas quantities from settlement inventory items when no gas hash is supplied, reads/writes a structure's `operational_data['gas_storage']`, and checks sealing integrity, life-support units, and airlocks before pressurization. This establishes an existing gas-inventory connection, but not a complete Worldhouse-scale atmosphere program.
- The structure-oriented service currently calculates pressure from oxygen and nitrogen only, while the shared base service's default atmospheric mix also includes argon. Its reported `used_gases` and stored atmosphere composition also warrant review against the actual combined gas store. The inspected path reads settlement inventory to build an available-gas hash, but does not itself show a corresponding settlement-inventory deduction. These are concrete implementation/tuning review points, not reasons to change the Worldhouse design intent.
- The existing structure pressurization path defaults to a 100 m³ volume when it cannot derive a recognized structure volume, and its sealing gate requires an integrity value and a life-support unit. Those assumptions may be suitable for some human-rated structures but should not automatically define non-human-rated Worldhouse environments or large geological volumes.
- `Structures::CraterDome` provides a more explicit example of nested structures: it can add/remove contained structures and update their atmosphere records from the dome atmosphere while preserving each nested structure's sealing flag. This is useful existing precedent for environmental inheritance, but it is dome-specific code and does not prove that the same workflow is already integrated for Worldhouses.

**Development interpretation:** Treat the suitability mismatch and the pressurization details above as candidates for ordinary implementation refinement while the game is still being developed. The current code is a foundation, not a frozen contract. A mismatch should be classified as a likely tuning/integration item where the intended behavior is already clear; reserve a design conflict for cases where the intended behavior itself is genuinely ambiguous. No proposed code correction is approved by this documentation entry.


## Additional construction and lighting implementation findings — 2026-12-08

A focused inspection of the current covering and skylight code confirms that several panel concepts already have partial representation, but it does not establish a complete Worldhouse enclosure or lighting system:

- `Manufacturing::Construction::SkylightService` recognizes `basic_transparent_crater_tube_cover_array`, `transparent_cover_panel`, `solar_cover_panel`, `thermal_insulation_cover_panel`, and `structural_cover_panel`. Its material calculations distinguish glass/frame materials for transparent panels and solar-cell/graphene/glass/frame materials for the solar panel type. This is evidence of panel-type and construction-material handling, not proof that a completed solar panel is electrically connected to settlement generation, storage, or distribution.
- `Structures::Coverable` and `Structures::Shell` provide construction-job, material-request, equipment-request, panel-type, and shell-composition workflows. These are reusable foundations for enclosure construction.
- `Manufacturing::Construction::SegmentCoveringService` uses `modular_structural_panel` as its default Worldhouse-segment panel type and has separate material handling for `solar_panel_array`. Its current material recipe and equipment requirements are generic implementation data, not validated Luna engineering specifications. The service currently hardcodes minimum/quantity assumptions for printers, drones, assembly robots, transport equipment, and heavy lifters; these must be audited against the actual construction design rather than treated as authoritative requirements.
- `Structures::WorldhouseSegment#required_materials` also defines a separate generic panel/support/seal/mount material list. Reconcile this path with the segment-covering service so duplicate or competing material-request workflows do not silently define different construction requirements.
- The inspected panel and covering paths do not demonstrate the owner's staged transparent-panel assembly (first layer, later second layer, inter-layer air gap), dedicated fiber-optic daylight collectors/distribution, or a complete solar electrical-generation connection. These remain design/integration gaps to investigate. A `solar_cover_panel` or `solar_panel_array` identifier alone must not be taken as proof of the complete power subsystem.
- No fiber-optic daylight collection/distribution implementation was located in this focused code search. The wiki's optical daylight and shared natural/artificial light-distribution direction therefore remains design intent, not an implemented capability established by this inspection.

- The legacy `multi_mission_lunar_base_pipeline.rake` contains a simulated sequence that reports the lava tube sealed/pressurized before crew arrival, along with simulated construction-completion messages. This is an exploratory/demo path, not evidence of a validated mission-complete simulation or a current crew-arrival prerequisite. The active Luna direction is that the first crew occupies independently life-supported starter habitats while robotic Worldhouse sealing and development continue.
- The architecture note `docs/architecture/isru/3d_printing.md` describes the first printed structure as solar-panel support and calls that sequence canonical across worlds. Reconcile this older broad statement with the current Luna direction: initial printing supports lava-tube settlement construction first, with orbital I-beams/panels and larger assemblies as later industrial capability. Do not let a generic or historical sequence override the current Luna wiki baseline without an explicit owner decision.
These findings are implementation observations, not changes to the confirmed design direction. Reuse the existing covering, shell, segment, and panel-type foundations where appropriate; identify the smallest genuine representation or integration gaps before proposing new systems. Do not promote the generic code's hardcoded material quantities, equipment counts, or panel recipes into universal Luna specifications.

## Purpose and Core Definition

A **Worldhouse** is an engineered, sealed environmental structure built around or within a suitable natural geological feature. Where suitable geology exists, adapting and enclosing that natural volume is the preferred approach over constructing an entirely artificial pressure vessel. The geological host can provide shelter and part of the physical boundary, reducing the amount of structure that must be built; suitability, structural condition, geometry, and engineering demands determine whether a particular feature is practical. This preference applies across worlds, not only to lunar lava tubes. A Worldhouse establishes a local environmental boundary without inherently changing the surrounding planet or moon.

A Worldhouse is defined by its enclosure and environmental-control capability, not by a mandatory breathable atmosphere, a particular biome, or one exclusive use. Its target atmospheric profile is selected according to the work it is intended to support. Enclosure, habitation, and atmospheric establishment are distinct capabilities: sealing a volume does not mean the gases needed to pressurize or condition it are available.

The Worldhouse is the enclosed site or environmental volume, not one giant building. The intent is to enclose a suitable geological area and construct ordinary settlement and operational structures within it. These may include habitation buildings, laboratories, factories, warehouses, greenhouses, utility buildings, and other facilities. The Worldhouse supplies the broader environmental boundary; the buildings inside it provide their own functions. Individual buildings do not all need to be independent pressure vessels or sealed habitats. Building-level environmental controls or containment are added where a particular use requires them.

A sealed lava tube is one Worldhouse configuration. Sealing the openings and controlling access to a natural underground void can establish a Worldhouse without constructing a roof over the entire landscape. An enclosed valley is another configuration, but requires a much larger engineered boundary around an open geological feature.

A Worldhouse is not itself planetary terraforming. Conditions inside the enclosure remain local unless a deliberate external connection or release operation is separately undertaken.

## Worldhouse Forms

### Sealed Lava Tube

A lava tube provides a naturally sheltered geological volume. Its skylights, entrances, access points, and other openings can be sealed or converted into controlled access points. Structural reinforcement and covering work establish the environmental boundary. The same general preference for using suitable natural geological volumes applies to other worlds and to other forms such as caverns, craters, valleys, and canyons.

Lava tubes are particularly relevant to initial settlement locations because a habitation module can be placed inside the tube while the larger Worldhouse is still being developed. The module provides its own life support and an initially occupied space; it does not imply that the entire tube is sealed, pressurized, or conditioned to a human-rated atmosphere.

**ESTABLISHED INTENT — 2026-11-26:** In the Luna initial-settlement pattern, the crew can occupy the initial habitation setup while robotic construction and sealing of the larger lava-tube environment continue. Occupancy of the starter module and completion of the Worldhouse are separate milestones. This is a deployment pattern, not a requirement that every Worldhouse be crewed during construction.

### Enclosed Valley or Canyon

A valley or canyon Worldhouse creates a much larger environmental boundary around an open landscape. Its perimeter, structural supports, roof or covering system, access points, and seals must collectively contain the intended internal environment. Once the area is enclosed, ordinary buildings and settlement infrastructure can be constructed within the protected volume; the entire enclosed landscape is not itself one building.

A valley does not become pressurized merely because its enclosure has been constructed. At closure, its internal atmosphere begins from the conditions present in the enclosed volume, subject to the construction and sealing process. On Mars, that may mean starting with the thin local atmosphere. Raising pressure above the natural Martian level and tuning the composition are separate operations that may take substantial additional time and resources.

The same separation between enclosure construction and atmospheric development applies to other Worldhouse forms, although the starting atmospheric conditions differ by location.

## Design Layers

Keep these concepts distinct when describing or planning a Worldhouse:

| Layer | Meaning |
|---|---|
| **Geological host** | The natural feature being enclosed or adapted: lava tube, valley, canyon, crater, or another suitable cavity. |
| **Structure and enclosure** | The engineered supports, panels, barriers, seals, controlled openings, and related construction. |
| **Environmental boundary** | The local volume whose pressure, temperature, and gas composition can be managed. |
| **Atmospheric profile** | The selected operating conditions for the intended use; human-breathable conditions are optional, not inherent. |
| **Internal structures and uses** | Ordinary buildings and facilities placed within the enclosure, supporting habitation, industrial work, research, biological incubation, contained ecosystem development, or compatible combinations. |
| **External coupling** | Any deliberate exchange with, or release into, the surrounding planetary environment. This is separate from ordinary internal operation. |

A terraforming-seed program is a possible biological use of suitable infrastructure, not a competing structure type. A Bio-Nursery is an incubation/adaptation capability that may be hosted within a Worldhouse or provided separately. See [Terraforming Seeds](../technical/biology/terraforming_seeds.md) and [Contamination & Biosafety](./contamination_and_biosafety.md).

### Openings and access hardware — domain boundary

The following owner-confirmed boundaries govern how natural geological openings and their associated access hardware are represented in the engine:

1. **Natural openings are geological features only.** `CelestialBodies::Features::AccessPoint` (the feature representation already described on this page) is the durable model for geological openings such as lava-tube entrances, skylights, and other natural cavities that serve as access points into or through a geological host.

2. **Airlocks, hatches, and seal kits are installed hardware at those features.** They are units — construction / installation outputs placed at an AccessPoint — not structures and not a second `AccessPoint` model. Their state (installed, operational, sealed) is independent of the underlying feature's own status.

3. **Built volumes that use an opening are structures associated with the feature, not replacements for the feature.** A hangar, connector tunnel, or similar enclosed volume is a structure occupying space connected to an AccessPoint; it does not replace the geological feature and must not be treated as one.

4. **Legacy `Structures::AccessPoint` is transitional only.** Do not extend it or design a structure-shaped `AccessPoint` or a `conversion_status` lifecycle as the durable model. The durable path is the feature → installed-hardware → associated-structure chain described above.

5. **Feature status and hardware/structure state are separate axes of information.** A feature's status (natural, adapted, sealed) describes the opening/place itself; unit and structure state describe installed hardware and built volumes independently. Do not conflate them.

## Construction and Enclosure

The frozen construction material describes a generic in-situ structural approach based on locally manufactured supports and panels. Its reusable design direction is:

- Survey and characterize the geological feature, including openings and access requirements.
- Plan the enclosure and any segments or structural subdivisions needed for the feature.
- Manufacture or provide load-bearing supports. The Luna concept uses regolith-derived, 3D-printed I-beams.
- Manufacture and install suitable panels or other covering elements.
- Seal joints, interfaces, skylights, entrances, and other openings; provide controlled access where required.
- Inspect and validate the enclosure before treating the larger volume as ready for atmospheric conditioning.

The source material describes structural, transparent, solar-integrated, and ruggedized/armored panel concepts. These are candidate panel functions, not a finalized universal panel catalogue. A Worldhouse does not need transparent panels across every section: use transparent glazing only where daylight, visibility, or another specific function justifies it. Some enclosure sections may instead use solar-generating panel assemblies to provide electricity to the settlement. Other sections can use opaque regolith panels, structural or armored covers, natural geological boundaries, or other suitable enclosure elements. Solar generation, transparent glazing, and structural enclosure are distinct functions; combine them in one assembly only where a suitable design supports that combination. The appropriate mix, materials, and panel arrangement depend on the geological host, structural loads, radiation and thermal requirements, local resources, and intended operating environment.

**Staged transparent panel assemblies — owner-confirmed design intent (2026-12-07):** Where a Worldhouse section needs transparent glazing, the current Luna reference concept uses an initial basic transparent panel layer, with a later upgrade adding a second, higher-quality transparent layer and an air gap between them. This is a treatment for selected transparent sections, not a requirement to make every enclosure segment transparent or to cover the entire Worldhouse in glass. Other sections may be enclosed with opaque regolith panels, structural/armored covers, suitable locally manufactured components, or the natural geological boundary. Do not collapse the two transparent stages into a single premium panel installation or assume both layers must be installed before the first transparent section can be completed and tested. The detailed layer order, support arrangement, air-gap sealing/venting, inter-layer access, thermal behavior, structural loads, and repair/replacement method remain design questions for the construction task. The air gap is part of the layered panel assembly; it is not the Worldhouse's shared atmosphere and must not be treated as an occupied or automatically pressurized volume.

A candidate construction sequence is **support/bracing → panel installation → sealing → enclosure validation**. It is a useful organizing model, not a claim that every Worldhouse follows one identical sequence or that every construction step must finish across the entire site before any local occupation can begin.

Construction may be carried out incrementally. Inflatable habitats or other independently life-supported modules are a practical early habitation step on worlds where establishing a large enclosed volume and supplying its atmosphere would take longer. Occupants can live in these starter habitats while robotic equipment continues structural work, sealing, and expansion around or near them. Once the larger area is enclosed and its environment is established to the required operating conditions, ordinary buildings and facilities can be built and operated inside it. Those structures are not presumed to be individually pressurized shells; their internal environmental systems depend on their purpose and on the conditions maintained by the Worldhouse. The exact boundaries between occupied space and active construction areas must be designed for the actual deployment. This is a general deployment option, not a Luna-only rule or a requirement that every Worldhouse be built around an occupied starter habitat.

## Starting Environment During Construction and Seal Testing

Construction begins under the **initial local planetary environmental conditions** at the site. The starting environment is not presumed to be vacuum, and it is not presumed to be habitable. The geological feature and exposed work area have the atmosphere and environmental conditions naturally present there; construction methods, equipment, materials, and work procedures must account for those conditions.

When the enclosure is sealed, it retains the atmosphere present within the enclosed volume at that point, subject to gas exchanges and leakage that occur during construction and sealing. Sealing establishes the environmental boundary; it does not itself pressurize the volume or supply a different gas mixture.

Where a world or moon has an atmosphere, that atmosphere may provide an initial gas source for post-sealing pressure buildup and seal-integrity testing. Capture and compress suitable local gases where available; other sources can include gases released or extracted from local materials, recovered from settlement and industrial operations, produced as industrial coproducts, or imported. A Worldhouse on a world with a useful atmosphere can therefore begin by retaining and supplementing the local gas mixture even when that mixture is not suitable for people. The gas does not need to be made breathable before it is used to establish a controlled internal pressure.

The initial pressure strategy is selected for the site, enclosure, intended uses, available gas inventory, and pressure-differential risks—not by one universal planetary rule. Where gas is readily available and the enclosure is intended eventually to support human habitation, it may be brought relatively early to approximately the pressure of its independently pressurized habitats, even while the shared atmosphere remains unbreathable. Keeping the pressure differential between the shared volume and occupied habitats modest can reduce the consequences of a local habitat breach; it does not eliminate the need for structural integrity, isolation, monitoring, and breach controls. Where gas is scarce or expensive, as on Luna, the initial shared-volume target may instead be a controlled low positive pressure, with pressure raised as additional gas becomes available. The exact target and trajectory remain site-specific engineering decisions.

A location with effectively no atmosphere, such as a lunar lava tube, has no useful ambient planetary gas source for this purpose; gas must instead be supplied from stored, produced, recovered, or imported inventory. The same overall atmospheric-development process applies across worlds and Worldhouse forms, while the starting gas sources, pressure trajectory, and economics differ.

Pressure-based seal validation is a deliberate commissioning step, not an incidental benefit of filling the Worldhouse. Complete the appropriate pre-pressurization inspections first, then introduce a suitable test gas and raise the enclosed volume to a selected test pressure. The resulting pressure differential makes it possible to evaluate whether the enclosure and its joints retain gas under load. Monitor pressure retention, leakage, structural movement, and the behavior of seals and interfaces; isolate and inspect suspect sections, repair defects, and repeat the test as needed. The test gas does not need to be breathable.

The test pressure must be selected for the site, enclosure design, available gas inventory, and structural limits. It is not automatically the final operating pressure. On an atmospheric world such as Mars, where local gas is available, the shared volume may be brought relatively early to approximately the pressure of independently pressurized habitats. This both provides a meaningful pressure test and reduces the pressure differential across habitat walls if a local habitat breach occurs, even though the shared atmosphere remains unbreathable. On Luna, where there is no useful ambient gas source and imported gas is costly, use a controlled low positive test pressure supported by available stored, recovered, or produced gas. Passing a test at that pressure does not certify the enclosure for a higher pressure; repeat integrity checks as the shared pressure is increased later.

Initial acceptance is conditional, not permanent. Continue pressure and leak monitoring during operation, after repairs, and as the enclosure is expanded or its pressure changes. Where practical, use isolation or segmentation so a local defect can be investigated and repaired without treating the entire Worldhouse as one indivisible failure zone.

After the relevant pressure-retention and structural checks pass, atmospheric processing and composition management can proceed as a staged operating program. Gas capture, separation, processing, storage, and controlled additions or removals may continue over an extended period; the shared atmosphere does not have to become breathable as soon as pressure is established. The pressure target can be held while the gas inventory and composition are progressively developed.

The initial pressure-building operation uses a suitable compressor or gas-transfer system to introduce available gas and raise the enclosure to its selected test/early operating pressure. On an atmospheric world this may draw from local planetary gas; on an airless body it must use stored, recovered, or produced inventory. This pressure-building equipment is distinct from the subsequent gas-separation and atmospheric-conditioning process. The compressor may support later pressure management as required, but it is not the gas separator.

The **atmospheric processing and conditioning system** circulates the gas already inside the Worldhouse through separation and processing equipment. The initial internal atmosphere is not assumed to have the desired composition. Separated streams are routed to processing, storage, other industrial consumers, or controlled exhaust as appropriate. A MOXIE-like CO₂ processor is one example: it can receive CO₂ separated from the circulating atmosphere and produce oxygen and carbon monoxide. Other worlds or target profiles may require different processing equipment and feedstocks. Additional raw local atmosphere, gases extracted from local materials, recovered operational gases, industrial coproducts, and imported gases can supplement the internal circulation loop as needed. The processor's feed pressure is regulated to its own requirements.

The system has two linked but distinct atmospheric objectives: **building a suitable gas inventory and pressure buffer**, then **tuning the mixture toward its selected final profile**. It must acquire and retain enough suitable buffer gas—such as nitrogen, argon, or another compatible gas available at that location—before attempting final breathable-atmosphere tuning. Buffer gas may be recovered from a local atmosphere, extracted from local resources, recovered from operational exhaust, produced through compatible industrial processes, or imported. A gas-separation and storage capability allows useful gases to accumulate instead of being discarded or immediately consumed.

For a human-use Worldhouse, oxygen production and other composition changes are controlled against the target mixture rather than allowed to drive any component above its intended fraction. A MOXIE-like CO₂ processor may provide oxygen from an available CO₂ stream, but it is only one part of the larger gas-management system. The system must also recover or acquire the required buffer gases, manage CO₂ and other unwanted components, and control total pressure. It must support both adding and removing each controlled gas as needed. The final breathable profile is approached only when the required buffer-gas inventory and processing capacity are available. Other Worldhouse uses may select a non-breathable target profile and do not need to follow a human-atmosphere endpoint.

This is a recirculating and demand-driven system, not a one-time fill followed by a static oxygen-generation step. It coordinates internal circulation and separation, supplementary external feedstock, processing, gas additions and removals, mixing, pressure regulation, and the attached tank farm. The separator is also a shared industrial resource that can supply other processing operations, not equipment dedicated solely to the Worldhouse. These are functional roles, not a finalized equipment count, layout, or blueprint; some roles may be combined. Oxygen production alone does not make the enclosure habitable: the complete gas mixture must reach its specified composition while pressure is maintained at the target operating level. A MOXIE-like processor is an illustrative capability, not a claim that such hardware is already implemented in the game.

An attached **gas tank farm** provides buffer and reserve storage for the conditioning system. It holds captured feed gases, processed products, supplementary gases, and useful coproducts when they are produced or acquired faster than they are immediately consumed. Stored gases can then be drawn into processing or supplied to the enclosure as demand requires, smoothing differences between intake, processing throughput, and atmosphere-conditioning demand. Track the identity and quantity of each gas in inventory, with storage capacity and compatibility constraints; do not treat the farm as one undifferentiated gas volume or assume that all gases can share the same tanks. The number and arrangement of tanks, pressure/temperature regimes, and detailed storage hardware remain open engineering decisions.

The CO produced by this reaction is a separate coproduct stream, not oxygen and not automatically waste. It may be captured for compatible downstream industrial processes, stored for later use, or vented through a controlled path when there is no useful demand and the receiving environment can accept it. In a human-use Worldhouse, do not release CO into occupied breathable space; route it to storage, processing, or a controlled exhaust destination. The same basic CO₂-splitting reaction and coproduct-handling choices are already part of the Venus HLT harvester design: its CO can be vented to the Venus atmosphere, retained in mixed-volatiles cargo, or stored in an optional dedicated capacity. See [Skimmers & Mixed Volatiles](../logistics/skimmer_and_mixed_volatiles.md). The Venus craft's specific onboard fuel-support configuration is not a requirement for a Worldhouse processor.

The enclosure is not human-ready while its local planetary gas mix remains unsuitable.

## Openings and access hardware — domain boundary

The following domain boundaries apply to Worldhouse enclosure features, their openings, and the hardware installed at those openings. They distinguish geological properties from manufactured assets and prevent conflating feature models with construction outputs.

1. **Natural openings are geological features only.** `CelestialBodies::Features::AccessPoint` (or the equivalent feature representation) describes a geological opening — its type, dimensions, and location within the underlying terrain. It is a property of the planet or moon's geology, not a constructible structure.

2. **Airlocks, hatches, and seal kits are installed hardware at those features.** These are units produced by manufacturing / construction workflows and placed at an AccessPoint or other geological opening. They are **not** structures in their own right, and they do **not** constitute a second AccessPoint model layered on top of the feature.

3. **Built volumes that use an opening are structures associated with the feature.** A hangar bay, connector tunnel, or similar built volume may reference the same geological opening for access but does not replace the feature itself. The structure and the feature remain separate records.

4. **Legacy `Structures::AccessPoint` is transitional and must not be extended.** Do not design a structure-shaped AccessPoint or introduce a `conversion_status` lifecycle as a durable model. Treat existing legacy data only as migration artifacts, not as guidance for new design.

5. **Feature status describes the opening; unit and structure state describe hardware separately.** The sealed / unsealed condition of an AccessPoint is distinct from whether any particular airlock unit is operational, under construction, or in inventory. A Worldhouse segment's `enclosed` or `operational` status does not automatically imply that every installed opening is pressurized, sealed, or even physically present yet.

## Atmospheric Establishment Is a Separate Program

Construction and sealing create the environmental boundary. They do not, by themselves, establish the final pressure or gas composition.

After the relevant volume is sufficiently enclosed and its integrity is accepted, atmospheric establishment and conditioning can proceed as a separate, potentially lengthy operating program. Depending on the target profile, this may involve:

1. Assessing the gas and pressure conditions present when the volume is enclosed.
2. Acquiring or producing the required gases.
3. Transferring gases into or out of the enclosed volume.
4. Raising or otherwise adjusting pressure toward the selected operating conditions.
5. Adjusting gas composition and other environmental variables toward the target profile.
6. Monitoring stability and making further corrections as the environment is operated.

For a large enclosed valley on Mars, the local atmosphere can provide substantial feedstock for initial pressure buildup and later gas separation, oxygen processing, and buffer-gas recovery. A human-use Worldhouse may be brought relatively early to approximately habitat pressure while its atmosphere remains unbreathable; the buffer-gas inventory and final composition are developed over time.

For a lunar lava tube, the starting external environment is effectively vacuum rather than a useful ambient atmosphere. Gas must be recovered, produced, stored, or imported, so the shared volume may begin at a controlled low positive pressure and be raised as the available inventory grows. A local habitation module can provide an occupied, independently life-supported space while the larger tube remains under robotic development. These are different resource strategies within the same general atmospheric-development lifecycle, not different definitions of a Worldhouse.

No universal pressure target, gas recipe, pressurization rate, conditioning duration, or seal-test duration is established by this page. Do not carry historical example values forward as game-wide requirements.

## Atmospheric Profiles and Uses

The atmosphere is selected for the intended operating environment. Illustrative profile families retained from historical design material include:

- **Industrial or robotic:** Conditions selected for manufacturing and equipment operation; a human-breathable oxygen mix is not automatically required.
- **Biological or pre-terraforming:** Conditions selected for particular organisms, incubation, research, or contained ecosystem work.
- **Human-rated:** Conditions that support human occupancy and its associated life-support and safety requirements.

These are purpose categories, not finalized recipes. Exact compositions, pressure ranges, thermal and humidity requirements, and transition procedures remain open.

A Worldhouse may be dedicated to one purpose or support mixed use. Its overall enclosed environment may take substantial time to bring to human-rated conditions, especially when the enclosed geological area is large and the required atmospheric gases and processing capacity are not yet available. The structures inside it therefore do not all have to share the same human-rating status. A settlement may contain human-rated habitation or work buildings alongside non-human-rated industrial, robotic, experimental, or biological facilities while the wider Worldhouse is still being developed.

The individual structures inside the Worldhouse remain separate physical assets represented by the existing structure model; they are not collapsed into one Worldhouse-wide construction record. Construction and development progress is tracked for each individual structure separately from the enclosure's own construction, sealing, atmospheric conditioning, and readiness. Consequently, a Worldhouse can remain under construction or not yet be human-rated while particular internal structures are already complete and operational, others are still being built, and others remain planned. The Worldhouse's overall environmental state and each structure's own development state are related but distinct.

A structure's rating is determined by the environment and safeguards required for its intended occupants and operations, not automatically by the rating of the Worldhouse as a whole. A non-human-rated facility may operate in a non-human-rated portion of the enclosure, or may require its own local containment or environmental boundary if its processes are incompatible with surrounding occupied areas. Conversely, a human-rated building can provide a safe occupied environment before the entire Worldhouse reaches human-rated conditions. The exact division between shared ambient conditions, local building systems, and separated zones depends on the facility and its hazards.

Different activities may require separate internal zones, access controls, containment boundaries, environmental conditions, or dedicated systems. Do not assume all functions can share one undivided volume. Equally, do not assume every function requires a completely independent life-support plant; the actual engineering boundary remains to be determined.

## Local Environment, Biosafety, and Planetary Interaction

A Worldhouse creates a local controlled environment. Its internal atmosphere and biological processes do not automatically change the external planetary atmosphere, hydrosphere, or open biosphere.

Contained organisms may be researched, incubated, adapted, or used in a seed program without implying that they have been released to the surrounding world. Deliberate release, unsealing, or another form of external coupling is a separate operation requiring its own environmental and biosafety assessment. It is not an automatic final stage of every Worldhouse.

See [Contamination & Biosafety](./contamination_and_biosafety.md) for containment and residual-risk principles, and [Planetary Protection & Environmental Governance](./planetary_protection_environmental_governance.md) for the broader protection framework.

## Relationship to Other Infrastructure

- **Habitation modules:** Can provide an independently life-supported occupied space inside a larger lava-tube Worldhouse during incremental construction.
- **Life support:** Supports occupied modules and any human-rated zones; it should not be assumed that the entire Worldhouse shares the module's atmosphere. See [Life-Support Systems & Waste Recycling](./life_support_systems_and_waste_recycling.md).
- **ISRU and fabrication:** Local materials can support structural manufacturing and expansion. See [ISRU Fabrication Chain](../technical/isru_fabrication_chain.md).
- **Terraforming-seed programs and Bio-Nurseries:** Optional biological uses hosted in suitable structures; they do not define the Worldhouse structure itself.
- **Planetary terraforming:** A separate, larger-scale activity. A Worldhouse may support experiments or contained biological work, but is not itself a planetary-atmosphere modification.

## Location-Specific Enclosure and Panel Manufacturing

Worldhouse enclosure materials and panel designs are site-specific. A basic transparent panel is the intended first layer for selected sections of the current Luna lava-tube concept, using locally produced lunar glass and metal where the required production and fabrication capabilities are available. This is not an early output of the regolith 3D printers. The transparent panel requires its own glass, metal, and panel-fabrication/assembly chain; the relevant smelting, material recovery, glass production, and manufacturing capabilities must be established before that enclosure stage is scheduled.

### Solar generation, daylight collection, and controlled lighting

The Luna reference concept should combine **solar electricity generation** with **passive collection and distribution of natural daylight**, using separate panel functions where appropriate:

- **Solar-generating panels** convert available sunlight into electricity for the settlement and its systems. Their output connects to the settlement electrical network and must be considered alongside storage and other available power sources.
- **Daylight-collection and redirection panels** capture available natural light and channel it into selected Worldhouse areas through fiber-optic distribution. Their purpose is useful interior illumination, not necessarily electricity generation.
- **Artificial lighting** supplies controllable illumination when natural daylight is unavailable or insufficient, and supports an interior day/night schedule suited to settlement operations and biological needs.
- **Shared light-distribution capability** is the long-term direction across most worlds: route both collected natural daylight and artificial light into the settlement through an integrated optical distribution network, including fiber-optic runs and appropriate delivery points. The sources remain distinct and independently controllable, but should be planned to work through common distribution infrastructure where practical rather than as unrelated lighting systems. Some spaces may still use direct fixtures or specialized lighting where that is more suitable.

The need and operating schedule vary by world. Mars is relatively close to Earth's day length, so adapting a near-24-hour human and biological lighting schedule is comparatively straightforward; it is a useful baseline, not a reason to omit the system. Luna's much longer day/night cycle makes artificial supplementation and controlled scheduling especially important. Other worlds may have longer or shorter rotations, irregular daylight availability, persistent shadow, or enclosed/underground settlements with little direct sunlight. Therefore, most settlements should be designed to collect and distribute natural light where practical, supplement it with controllable artificial light, and manage the interior cycle independently of local sunrise and sunset. The mix and placement should follow daylight access, enclosure layout, interior uses, and biological requirements. Plan controls to blend, switch, or schedule natural and artificial inputs by zone, while coordinating optical distribution, electrical demand, and the settlement power system. Do not assume photovoltaic panels directly provide interior daylight or that solar generation alone covers lighting demand at every hour.

Regolith 3D printers produce basic regolith panels, a versatile, commonly used panel product, as well as I-beams and other printable components where supported. On Luna, abundant depleted regolith makes the feedstock for basic panels inexpensive. Depending on the application's required properties and the materials available locally, additives or other constituents may be needed; do not assume one universal panel recipe or that every application needs the same additions. Together, basic regolith panels and printed I-beams are useful starter construction options: they can be produced relatively early once suitable printers, feedstock, and supporting capability are available. Panels can serve many purposes, including walls and floors in a Worldhouse or other facility, and other construction or equipment applications. I-beams provide another straightforward locally produced structural option. These are reusable component capabilities across the game, not Worldhouse-only products: panels and I-beams may be used in surface facilities, orbital structures, and spacecraft when the relevant structure or craft blueprint calls for them. Their use in any particular application remains subject to that design's material, environmental, and performance requirements. Basic regolith panels remain distinct from transparent glass-and-metal panels: the printers do not produce transparent glazing, and the regolith-panel capability does not replace the separate glass and metal manufacturing chain.

The initial basic transparent layer is a starting stage, not a universal panel specification for every Worldhouse location. Different host geology, local materials, external environment, thermal conditions, radiation exposure, structural geometry, and intended use may require different panel materials, variants, support systems, insulation, shielding, and assembly details. The planned later Luna upgrade is a higher-quality second transparent layer separated from the first by an air gap. The air gap is part of the layered panel assembly, not the shared Worldhouse atmosphere; its sealing, venting, monitoring, and maintenance arrangements remain open design questions.

The manufacturing sequence must be capability-driven. Site survey and early preparation, and production of regolith structural members where their feedstock and printer capabilities exist, may proceed before the transparent-panel manufacturing chain is ready. Do not schedule installation of the first transparent layer until the necessary glass and metal feedstocks, processing, panel fabrication, assembly, transport, and installation capabilities have been verified. Do not assume that every location can use the Luna material chain or the same panel design.

## Open Engineering Questions

The following details are not settled by the current wiki intent:

- Geological suitability criteria and the supported range of host-feature geometries.
- Structural load cases, anchoring, bracing layout, material properties, and safety margins.
- Panel construction, transparency, shielding, solar integration, joints, and replacement methods.
- How skylights, entrances, access points, airlocks, hangars, and service connections are treated in each form.
- Construction segmentation, robotic equipment requirements, inspection methods, and acceptance criteria.
- What constitutes sufficient enclosure integrity for atmospheric establishment; historical references to a complete seal are not yet a universal accepted rule.
- Pressure-management trajectories, gas sourcing, compression and processing capacity, composition tuning, and stabilization time.
- Environmental zoning and the extent to which power, thermal management, atmospheric processing, and life support can be shared.
- How construction, occupancy, and biological containment boundaries are represented together.
- Maintenance, leakage, repair, and long-term operating requirements.

## Historical Source Conflicts and Reconciliation

The frozen documents contain different generations of Worldhouse framing. They remain unchanged; this page records how their claims are treated in the current wiki.

| Frozen source | Historical framing or claim | Current treatment |
|---|---|---|
| `docs/architecture/intent/worldhouse_intent.md` | Worldhouse as a pressure-sealed, atmosphere-neutral vessel; atmosphere selected after sealing. | Consistent with current structure/profile distinction. Its suggestion that the volume is then simply filled is not a duration or operational specification. |
| `docs/architecture/systems/environmental_volume_intent.md` | Separate structural and atmospheric-content layers; illustrative industrial, biological, and human profiles; complete sealing before gas injection. | Useful conceptual source. Exact profiles and a universal 100% sealing gate remain unconfirmed. |
| `docs/architecture/structures/worldhouse_design.md` | Worldhouse primarily described as a segmented, pressurized, breathable habitat, with fixed segment fields, panel dimensions, population formula, and a pressurized status transition. | Historical human-habitat framing conflicts with current atmospheric optionality. Its numeric and schema-like details are not adopted as current requirements. |
| `docs/architecture/simulation/construction_system.md` | Lunar sequence seals and pressurizes the whole tube before crew arrival; Mars example gives a staged 40 kPa-to-human-atmosphere path. | Conflicts with the current Luna pattern of occupied, independently life-supported modules while robotic Worldhouse construction continues. The Mars pressure values and durations are historical examples, not established targets. |
| `docs/architecture/simulation/atmospheric_maintenance_system.md` and `docs/gameplay/PLANETARY_TERRAFORMING_SOP.md` | Worldhouses treated as staged planetary-terraforming test facilities, with later unsealing and ecosystem release. | Not adopted as a mandatory Worldhouse lifecycle. Internal containment remains distinct from any deliberate external release or planetary interaction. |

## Related Wiki Pages

- [Settlement Infrastructure](./settlement_infrastructure.md)
- [Surface Habitat Options](./surface_habitat_options.md)
- [Life-Support Systems & Waste Recycling](./life_support_systems_and_waste_recycling.md)
- [Contamination & Biosafety](./contamination_and_biosafety.md)
- [Planetary Protection & Environmental Governance](./planetary_protection_environmental_governance.md)
- [Terraforming Seeds](../technical/biology/terraforming_seeds.md)
- [ISRU Fabrication Chain](../technical/isru_fabrication_chain.md)
