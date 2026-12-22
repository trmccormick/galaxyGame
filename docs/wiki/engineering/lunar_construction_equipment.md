# Lunar Construction Equipment

**Status:** Owner-confirmed equipment-family design intent; individual fleet requirements and designs remain open.

This page records the intended relationship between lunar construction equipment and familiar Earth construction-site machinery. Earth equipment is a functional analogy for identifying machine roles, not a source of directly transferable lunar specifications. Lunar designs must be developed around the Moon's environment, local materials, terrain, power, maintenance, autonomy, and operating constraints.

## Established craft-family direction

### RH series — bulldozer family

RH-100 through RH-400 are bulldozer craft. The family's foundational operational need is to move and position regolith around the worksite, including delivering material to the feedstock stockpiles used by TEU/PVE processing. Pushing, spreading, redistributing, rough-grading, and leveling terrain are natural extensions of that bulldozer role.

- **RH-100** is the bulldozer craft used in the HLT demonstrator. It moves regolith and levels the landing area.
- All RH-100 through RH-400 craft retain the bulldozer/earthmoving identity. The individual variants' dimensions, capacities, and detailed performance must come from their own reviewed designs; do not infer them from the family range alone.
- Do not treat an RH craft as a dump truck or efficient long-distance bulk hauler, excavator, or dedicated sintering machine. Bulk transport remains a separate capability to evaluate.

### RS series — smaller modular craft chassis

The RS series consists of craft smaller than the RH bulldozers. An RS craft is a versatile chassis/platform that may carry optional equipment attachments; it is not inherently a sintering vehicle.

- The microwave-regolith-sintering unit is one optional attachment/configuration for an RS craft. It is not the craft itself and does not define the RS series.
- Other RS attachments and operational uses may be identified as gameplay and construction requirements become clearer. Do not prematurely constrain the series to sintering or invent an attachment catalog.
- In the HLT landing-pad demonstrator, an RS craft configured with the optional microwave unit may sinter selected prepared regolith surfaces where a fused or hardened surface is required. Surface verification follows.

Do not collapse an RS craft and any one attachment into a single asset identity, and do not substitute the older standalone LSPU concept for the modular craft-plus-optional-attachment approach.

## Additional construction-site machine roles to evaluate

An operational construction site needs a material-handling chain, not just a dozer and a sintering machine. Earth construction and mining equipment provides useful role analogies:

| Earth equipment analogue | Lunar construction function to evaluate |
|---|---|
| Dump truck / articulated hauler | Carry bulk regolith, including suitable depleted regolith from PVE/TEU processing, from the processing area to a lava tube or other worksite; unload at the required location. |
| Excavator | Excavate, cut, trench, remove unsuitable material, shape slopes, and load haul vehicles. |
| Wheel loader | Scoop and load loose material, move aggregate over shorter distances, and handle stockpiles. |
| Motor grader | Fine-grade a prepared surface to a target elevation, profile, and smoothness after bulk earthmoving. |
| Compactor / roller | Densify suitable placed fill where the material and engineering requirements call for mechanical compaction. |
| Crane / material handler | Lift, position, and recover large equipment, structural members, modules, and construction cargo. |
| Screening / sizing plant | Separate regolith by particle size or prepare material streams for particular construction uses, if required by downstream work. |
| Survey / inspection vehicle | Characterize terrain and material, measure elevations and profiles, and verify completed work. |

These are candidate capabilities, not a commitment to build one dedicated lunar vehicle for every Earth machine. Some functions may be combined through machine design, interchangeable attachments, or shared infrastructure. That should be decided from actual operating requirements rather than assumed in advance.

## Lava-tube floor preparation use case

A candidate material flow is:

1. PVE/TEU processing produces a depleted-regolith stream.
2. A dedicated haul vehicle carries suitable material from processing and stockpile areas into the lava tube.
3. The hauler unloads material at selected floor locations.
4. RH-series earthmoving equipment pushes, spreads, and rough-levels the placed material.
5. A fine-grading capability may be needed to achieve the required floor profile.
6. An RS-series craft configured with the optional microwave sintering attachment can sinter selected areas where a hardened surface is required.
7. Survey and inspection verify the resulting floor.

The dump-truck/hauler role is a distinct capability gap: RH-100 is a bulldozer-like earthmover, not the assumed bulk transport truck. The hauler's payload, unloading arrangement, traction, dimensions, route access, autonomy, dust management, and interaction with the receiving earthmoving equipment all require design work.

Do not assume every part of a lava-tube floor must be sintered or mechanically compacted. Surface treatment should follow the intended use and engineering requirements of each area.

## Design and evidence guardrails

- Keep the RH-100 through RH-400 bulldozer family distinct from the smaller RS modular craft family and from future bulk-hauling capability.
- Treat the microwave sintering unit as one optional RS-series attachment, not as the defining identity or required configuration of the RS craft.
- Treat PVE/TEU depleted regolith as a candidate fill source; verify its actual composition, physical properties, availability, and suitability for the intended use before specifying it as construction fill.
- Do not invent payloads, dimensions, masses, power, throughput, speeds, grades, compaction targets, sintering parameters, or fleet counts.
- Use Earth machine analogies to identify functions and workflows, not to copy terrestrial specifications.
- Evaluate whether one vehicle can perform multiple roles safely and efficiently before creating a new craft family for each role.
- Keep individual machine designs, blueprints, operational data, and implementation work subject to separate review and approval.

## Related references

- [HLT Prototype demonstration](hlt_prototype_demonstration.md) — current demonstrator scope and mission validation boundary.
- [Robots](robots.md) — existing robotic construction and lava-tube equipment context.
- [Unit & Manufacturing blueprints](unit_and_manufacturing_blueprints.md) — equipment blueprint and operational-data conventions.
- [Logistics and hauling](../logistics/logistics_and_hauling.md) — general transport and hauling intent.

## Real-world basis and practical gameplay scope

Real-world construction and mining equipment should inform the design by revealing practical functions, material flows, and operational constraints that a lunar settlement or worksite may need. This is a reference model for sound worldbuilding and coherent equipment roles, not a requirement to reproduce a complete terrestrial construction fleet in GalaxyGame.

Gameplay should determine the level of detail. Evaluate each capability against its value to the player's decisions and the game's core loops: whether it creates a meaningful logistics or construction choice, supports a distinct operation, or enables a useful progression. Where separate real-world machines would add little gameplay, simplify them into a shared craft, interchangeable attachment, facility process, or abstracted operation. Prefer distinct craft only where their different roles matter in play.

Accordingly, the dump-truck/hauler, excavator, loader, grader, compactor, material handler, screening, and survey roles remain candidates for evaluation. They are not a checklist of vehicles that the game must implement. The design review should recommend a practical subset and an appropriate abstraction level before any individual designs or implementation are authorized.

