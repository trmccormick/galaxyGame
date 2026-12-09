# HLT Mk1 — Early Starship Variant References

> **Code Alignment Status:** `DESIGN INTENT`  
> **Source snapshot:** Owner-supplied early variant JSON files reviewed 2026-12-08.  
> **Purpose:** Preserve useful craft-fitting and equipment requirements from the early Starship-named HLT Mk1 design work. This is a historical design reference, not a declaration that every listed component exists, fits, or is runtime-supported.

## Naming and relationship to the current HLT family

**OWNER CLARIFICATION — 2026-12-08**

“Starship” was the early working name for the operational **HLT Mk1**. These Starship JSON records are therefore early HLT Mk1 design references, not a separate craft family and not additional vehicles to add beside the HLT.

The records share `base_craft: starship` and describe different recommended configurations. Preserve the useful fitting suggestions when reviewing current HLT Mk1 manifests. Do not discard a requirement merely because a newer manifest omitted it, and do not copy every early recommendation blindly.

The HLT Prototype remains a separate experimental demonstration vehicle. HLT Mk1 supports the Luna precursor/buildout role; Mk2 and Mk3 retain their later Venus- and Titan-harvesting roles.

## Early variant records

The following values are transcribed from the supplied JSON records. They are design-record values, not independently validated performance or payload calculations.

| Early record | Human rated | Dry mass | Payload capacity | Cargo volume | Recommended fit emphasis |
|---|---:|---:|---:|---:|---|
| Standard | Yes | 100,000 kg | 100,000 kg | Not specified | Crew habitat and standard life support |
| Landing | Yes | 105,000 kg | 95,000 kg | Not specified | Crew life support plus planetary landing systems |
| Lunar | Yes | 120,000 kg | 100,000 kg | Not specified | Enhanced life support, CO₂/oxygen handling, water and waste recovery |
| Cargo | No | 85,000 kg | 150,000 kg | 1,600 m³ | Autonomous high-capacity cargo transport |
| Landing Cargo | No | 92,000 kg | 130,000 kg | 1,400 m³ | Autonomous cargo delivery with planetary landing capability |

All five records list a maximum fuel mass of 1,200,000 kg and six Raptor engines, one LOX tank, and one methane tank. The records also specify different module, unit, external, propulsion, and storage port counts; use the actual variant record when checking a proposed fit rather than assuming one universal port layout.

### Standard — crew transport baseline

Recommended modules:
- Life support module
- CO₂ scrubber module
- Air filtration system
- Fire suppression system
- Airlock module

Recommended units:
- Six Raptor engines
- One LOX tank and one methane tank
- One Starship habitat unit
- One storage unit

The record describes a human-rated interplanetary transport with standard life-support capacity and assisted navigation.

### Landing — crewed planetary landing

Retains the standard crew-support set and adds:
- Landing guidance system
- Retractable landing legs
- Landing radar

The record lists one habitat unit and one storage unit, with standard life support and assisted navigation. Landing is initially offline in the configuration record; planetary landing capability and required landing legs are specified.

### Lunar — enhanced crew-support configuration

The early Lunar record recommends:
- Life support module, CO₂ scrubber, CO₂ venting system, air filtration, fire suppression, and airlock modules
- Emergency power backup
- Six Raptor engines, LOX and methane tanks
- Starship habitat unit, storage unit, waste management unit
- CO₂/oxygen production unit, water recycling unit, and retractable landing legs

This is the most explicit early reference for enhanced crew-support, recycling, and onboard resource-processing equipment. Preserve these as candidate requirements when assessing crewed Luna missions. In particular, do not lose the CO₂ venting, emergency power, water recycling, waste management, or CO₂/oxygen-production suggestions simply because the standard or landing fit does not list them.

The file labels the life-support capacity as “enhanced” and requires landing legs. It does not establish that this configuration can replace permanent settlement life-support or industrial equipment.

### Cargo — autonomous cargo transport

Recommended modules:
- Autonomous control module
- Cargo management system

Recommended units:
- Six Raptor engines, LOX and methane tanks
- Four cargo bays
- Navigation unit
- Power distribution unit

The record is non-human-rated, specifies full navigation automation, and has no life-support installation. Its cargo system is listed as offline in the configuration record; this is not proof of an operational cargo implementation.

### Landing Cargo — autonomous planetary cargo delivery

Recommended modules:
- Autonomous control module
- Cargo management system
- Landing guidance system

Recommended units:
- Six Raptor engines, LOX and methane tanks
- Three cargo bays
- Navigation unit
- Power distribution unit
- Two retractable landing-leg units
- Landing radar

The record is non-human-rated, specifies full navigation automation and planetary landing capability, and lists no life-support installation. As with the cargo record, the cargo and landing systems are initially marked offline.

## How to use these references in current Luna manifest work

1. **Keep the chassis, fit, mission profile, and transported manifest distinct.** These JSON records are fitting recommendations for an early HLT Mk1 chassis concept. They are not themselves a mission cargo manifest or proof that the recommended hardware is installed.
2. **Compare before replacing.** For each current HLT Mk1 fit, compare its modules, units, port layout, landing equipment, cargo capacity, life support, power, and resource-processing equipment against the relevant early variant.
3. **Carry forward useful requirements.** Retain components that still serve the mission, including crew safety and life support, CO₂ handling, water/waste recovery, autonomous cargo control, cargo management, landing guidance, legs, radar, and power distribution.
4. **Do not assume all variants are simultaneous requirements.** The standard, landing, lunar, cargo, and landing-cargo records represent alternative configurations. Select or combine capabilities only where the mission and chassis compatibility support them.
5. **Validate against current data and code.** Check every referenced module/unit against current blueprints, operational data, lookup/assembly services, port compatibility, and mission execution. A recommended item may be missing, renamed, incomplete, or unsupported. Record those gaps; do not silently remove the requirement or invent a replacement.
6. **Treat missing physical data as an unresolved fit check.** Do not treat absent mass, volume, power, or interface data as zero or unlimited capacity.

## Manifest review implications

These historical fits are another source for the same reconciliation discipline used for robots. The current mission manifest must account for all required capabilities, not merely the hardware that happened to survive into the latest draft.

The generic NPC settlement-deployment plan uses a common robotic core of two CAR-300 deployment robots, one SMR-500 surveyor, and one HRV-400 resource harvester. These are distinct settlement capabilities and should be considered when reviewing full settlement-deployment manifests. The plan evolved from the original Luna work and is intended to adapt to other worlds using planetary/site data.

Do not confuse that generic settlement cargo baseline with the HLT Prototype demonstration manifest. The Prototype is deliberately bounded and does not automatically need the full NPC deployment package; add survey or resource-harvesting robots only if its selected demonstration tasks require them.

The early HLT fitting records apply to operational HLT Mk1 configurations, not to the experimental Prototype. Review them alongside the relevant Mk1 mission requirements before deciding what belongs on a crewed transport, cargo transport, or landing-capable Mk1 fit. Those variant records are candidates for evaluation, not a locked delivery sequence.

## Source files

Owner-supplied early JSON records reviewed 2026-12-08:

- `starship_standard.json`
- `starship_landing.json`
- `starship_lunar.json`
- `starship_cargo.json`
- `starship_landing_cargo.json`

The files describe recommendations and configuration metadata. They do not prove that all referenced component blueprints or operational data are present or that the application currently supports every fit.

---

**Status:** Historical HLT Mk1 fitting reference. Preserve useful design intent; verify component availability, compatibility, and runtime behavior before treating any fit as buildable or mission-ready.
