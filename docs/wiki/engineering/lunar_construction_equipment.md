# Lunar Construction Equipment

**Status:** Owner-confirmed equipment-family design intent; individual fleet requirements and designs remain open.

This page records the intended relationship between lunar construction equipment and familiar Earth construction-site machinery. Earth equipment is a functional analogy for identifying machine roles, not a source of directly transferable lunar specifications. Lunar designs must be developed around the Moon's environment, local materials, terrain, power, maintenance, autonomy, and operating constraints.

## Established craft-family direction

### RH series — bulldozer / earthmoving analogue

The RH family is modeled on bulldozers and related earthmoving machinery. Its central role is to move material over the work surface: push, spread, rough-grade, and level regolith.

- **RH-100** is the small bulldozer-like craft used in the HLT demonstrator. It moves regolith and levels the landing area.
- The RH family should retain its earthmoving identity. Do not assume an RH craft is automatically a dump truck, long-distance hauler, excavator, or dedicated sintering machine.
- Larger RH variants may have different capacities or work roles, but their individual roles and specifications must be established from their own reviewed designs. Do not infer them from the family name alone.

### RS-100 — microwave-regolith-sintering analogue

RS-100 is a separate craft based on microwave-regolith-sintering prototype research identified during the design work. The microwave sintering unit is an attachment mounted on the RS-100; it is not the craft itself.

Its role is to apply microwave energy to prepared regolith surfaces where a fused or hardened surface is required. In the HLT landing-pad demonstrator, RH-100 performs the earthmoving and leveling work, then RS-100 performs the sintering operation with its attached unit. Surface verification follows.

Do not collapse RS-100 and its microwave attachment into one asset identity, and do not substitute the older standalone LSPU concept for this craft-plus-attachment arrangement.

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
6. RS-100 can sinter selected areas using its attached microwave unit where a hardened surface is required.
7. Survey and inspection verify the resulting floor.

The dump-truck/hauler role is a distinct capability gap: RH-100 is a bulldozer-like earthmover, not the assumed bulk transport truck. The hauler's payload, unloading arrangement, traction, dimensions, route access, autonomy, dust management, and interaction with the receiving earthmoving equipment all require design work.

Do not assume every part of a lava-tube floor must be sintered or mechanically compacted. Surface treatment should follow the intended use and engineering requirements of each area.

## Design and evidence guardrails

- Keep the RH earthmoving role, RS sintering role, and future hauling role distinct.
- Treat the RS-100 microwave unit as an attachment to the RS-100 craft.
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

