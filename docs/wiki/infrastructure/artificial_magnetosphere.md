# Artificial Magnetosphere

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-14  
> *Audit Summary:* Not yet verified against code. Only points marked ESTABLISHED INTENT were stated by the owner. No dedicated blueprint or operational-data file is known for this structure yet; treat as a station-class / capital structure for classification until reviewed.

> **Wiki section:** Infrastructure  
> **Status:** DIRECTION  
> *Candidate design intent consolidated from prior lore, SOP, atmospheric-maintenance, Gemini session material, and 2026-11 owner direction on placement and sequencing. Not yet ESTABLISHED INTENT. Quantitative specs (field strength, mass, power, cost) remain OPEN.*

> **Cross-link:** Prerequisite language already appears in **[Terraforming Options](terraforming_options.md)** and **[Venus–Mars Ballistic Corridor](../technical/venus_mars_ballistic_corridor.md)**. High-throughput gas injection requires the shield to be active.

> **Cross-link:** Modular orbital panel swarms (reflectors / energy beaming) are documented in **[Modular Orbital Panel Swarms](modular_orbital_panel_swarms.md)**. Those are complementary atmospheric and power tools, not substitutes for the magnetosphere.

> **Cross-link:** Station and depot construction options (including lean moon outposts that can feed later capital builds): **[Station Construction Options](../engineering/station_construction_options.md)**.

---

## Purpose

An artificial magnetosphere (magnetic dipole shield) is a planetary-scale atmospheric-retention system. It protects a planet's atmosphere against solar-wind stripping using a planetary-scale magnetic field, with the current proposed architecture located at the planet–star L1 point. Without it, continuous bulk injection of volatiles remains a permanent utility cost ("leaky bucket"). With it, atmospheric retention approaches permanence and emergency imports can be terminated.

Mars is the current example on this page; the concept applies to any atmosphere-retention scenario where solar-wind stripping threatens long-term atmospheric viability.

This page records the recovered design intent, preferred placement and construction direction, open alternatives, and quantitative gaps that still need resolution before promotion to ESTABLISHED INTENT.

---

## Sequencing (DIRECTION — owner 2026-11)

1. **Orbital / moon industrial presence first** — establish useful orbital industry and access infrastructure. For Phobos/Deimos, survey-led mining outposts, in-place moon conversion, and separate orbital facilities remain alternatives; no single moon-development sequence is locked in (see station construction options).
2. **Magnetosphere next** — dedicated L1 station/structure, built largely from local (moon and orbital) feedstock plus imports where necessary.
3. **High-throughput atmospheric modification only after the shield is active.**
4. **Heavy Mars surface operations** may wait until after the shield (or at least until orbital presence is real); first access footholds do not require the magnetosphere.

The shield is progressive capital infrastructure, not a day-one requirement for opening Mars access. It **is** a hard gate before high-throughput gas injection.

---

## Preferred form — L1 station / structure (DIRECTION)

**What it is:** A dedicated station or capital structure at (or near) Mars–Sun L1 that hosts the superconducting dipole and its power systems — **not** a relocated moon.

**Why the magnetosphere does not depend on moving Phobos/Deimos to L1:**
- The current Asteroid Relocation Tug Mk1 cannot reposition either moon.
- The magnetosphere is a separate L1 structure and can be built using suitable local feedstock, orbital industry, and selective imports.
- A moon may be mined or converted in place without moving it to L1; an in-place slag-drive concept is a separate, still-open proposal for station-keeping and potentially very gradual orbital adjustment.
- Coupling the shield schedule to a whole-moon relocation would add a major dependency that the L1 structure does not require.

**Moon relocation toward L1** remains a possible later option under a separately developed higher-capability architecture. It is not required for the magnetosphere. In-place conversion and station-mounted propulsion are separate options and do not imply relocation toward L1.

**Blueprint / classification:** No dedicated blueprint or operational-data file is known yet. Until one exists, treat the magnetosphere platform as a **station-class capital structure** for planning and AI Manager scoring. Exact structure type and ports remain OPEN for review after this page.

---

## Primary Architecture — L1 Superconducting Dipole (DIRECTION / Recovered)

**Position**  
Mars–Sun L1 (Sun-World L1). Recovered lore states approximately **1 million miles ahead of Mars**.

**Core hardware**  
- Superconducting magnet / magnet coils  
- Nuclear or fusion power cores (early tiers)  
- Heavy structural alloys / I-beam framing  

**Material sourcing (preferred direction + recovered)**  
- **Preferred:** Structural and bulk material from Phobos/Deimos mines and local orbital industry, using the same construction techniques already used for stations/depots; specialty items (e.g. superconducting feedstock) imported as needed (Ceres/Belt sources appear in recovered notes).  
- Recovered lore also pointed at Ceres/Belt superconducting material delivered to a Mars L1 assembly site — compatible with the preferred path (imports for specialty mass, local for bulk).

**Priority**  
Mars is the clear first recipient. Recovered Planetary Terraforming SOP language treated orbital protection as early in the terraforming sequence. Owner direction (2026-11) clarifies: **orbital/moon industry and access footholds first; magnetosphere before high-throughput atmospheric modification** — not “no foothold until the shield exists.”

**Retention figures already in design material**  
- Atmospheric-maintenance language: ~98 % retention at the highest tier  
- `terraforming_patterns.json`: `magnetosphere_retention: 0.95`  

These numbers are treated as existing design intent, not newly invented values.

---

## Preferred Approach (Current Direction)

**DIRECTION — strong match to recent owner preference**

### Architecture choice

A dedicated **electromagnetic dipole station at Sun–Mars L1** is the preferred approach.

This is *not*:
- a relocated moon
- a planetary superconducting ring
- a Phobos plasma torus as baseline

### Specs (current direction)

| Parameter | Target (DIRECTION) |
|-----------|-------------------|
| Field strength at station | ~1–2 T (dipole) |
| Power requirement | ~1–2 MW (compact nuclear or equivalent) |
| Primary effect | Deflects solar wind; creates a protective magnetosheath over the planet; halts atmospheric stripping |

### Sequencing rule (locked)

1. **Orbital / moon industry first** — lean outposts, local feedstock capacity.
2. **Magnetosphere at L1** — deploy the dipole station.
3. **High-throughput atmospheric modification** only after the shield is active.

First-access footholds do **not** require the shield; the sequence gate applies to high-throughput gas injection.

### Post-shield pressure (native CO₂ outgassing)

After the shield goes up, native Mars CO₂ outgassing raises surface pressure passively — no additional injection required:

- **Practical ceiling:** roughly **3–6 kPa**
- **Absolute native ceiling estimate:** roughly **7–12 kPa**

This is a passive benefit of atmospheric retention, not an immediate terraforming win. Surface conditions remain thin atmosphere; further pressure increase requires deliberate atmospheric processing.

---

## Historical Shield-Tier Claims (Unverified)

A legacy source describes three shield-retention tiers. Preserve these as historical proposals only; they are not a validated power progression or an approved implementation sequence.

| Historical tier | Legacy label / basis | Retention claim | Current treatment |
|---|---|---:|---|
| Tier 1 | Fusion-powered | 60–80 % | Historical claim; compatible in broad terms with fusion as a possible power source, but the stated retention figure and operating design remain unverified. |
| Tier 2 | “EM-Core Retrofit” | 95 %+ | **Unresolved.** Do not expand “EM” as Exotic Matter or electromagnetic without owner/source confirmation. No mechanism, hardware, or power basis is established. |
| Tier 3 | Wormhole-stabilized | ~100 % | Historical claim only. Its physical mechanism, relationship to AWS/portal technology, power requirements, and whether it is a magnetosphere upgrade at all remain unresolved. |

The frozen `docs/architecture/systems/em_power_shield_tiers.md` uses “EM” in a historical energy/shield progression. The owner has clarified that Exotic Matter was likely explored at the time as an alternative energy source, while its current design use is portals and AWS. The old proposal is preserved as an explored option, not a current magnetosphere or settlement-power capability and not something permanently ruled out. The source's “EM-Core Retrofit” wording remains ambiguous: it may reflect that historical Exotic Matter energy concept, but its precise mechanism, hardware, and relationship to the shield have not been established.

**Terminology / architecture conflict — OPEN:** The meaning of “EM-Core” is not fully specified. Do not silently rename it “electromagnetic core,” assume a particular generator or Exotic Matter conversion mechanism, or build it into the current shield architecture. The historical EM-as-energy proposal is retained for future research; Tier 2's mechanism and Tier 3's wormhole relationship require clarification before either is treated as a viable design path.

Exact power draw in MW/GW was never recorded and remains OPEN.

---

## Prerequisite Relationship

High-throughput atmospheric injection (raw-gas mass-driver path or refined O₂/N₂ + CNT-shell path) requires the artificial magnetosphere (or equivalent L1 shield) to be already active. Otherwise injected gas is stripped by solar wind and the economics remain permanently leaky.

This relationship is already stated in the terraforming-options and ballistic-corridor pages; this page is the home for the shield itself.

Early Mars footholds, lean moon outposts, and orbital depot/station construction do **not** require the magnetosphere. Surface expansion and terraforming injection do care about sequencing relative to the shield (see Sequencing above).

---

## Alternative Architectures (OPEN)

These were mentioned in prior brainstorming and are recorded here so they are not lost. None have detailed design work.

| Architecture | Notes |
|--------------|-------|
| **Plasma torus** (Phobos/Deimos) | **OPEN** — higher complexity and mass compared with the L1 dipole. No further design. Does not by itself require relocating either moon. |
| **Equatorial superconducting loops** (surface / near-surface) | **OPEN** — studied in real literature; not developed in recovered game material. Higher complexity, mass, and power requirements than the L1 dipole approach. |
| **Orbital ring / distributed coils** | **OPEN** — not developed beyond the primary L1 concept. |
| **Later moon relocation as L1 anchor** | Optional higher-tier path only; not preferred baseline (see Preferred form). |

Solar louvers / orbital panel swarms and surface ion towers appear in earlier retention-tier discussions. They improve retention but are **not** magnetosphere substitutes; they remain complementary tools documented elsewhere.

---

## Venus Question (OPEN)

Recovered material treats Venus purely as the industrial / gas-source hub and does **not** design an artificial magnetosphere for Venus.  

Session discussion has left open the possibility that both Mars and Venus may eventually receive the technology family. Until a decision is recorded, Venus remains OPEN.

---

## Construction Notes

- **Preferred build path:** After moon mines and local stations/depot exist, construct the L1 magnetosphere platform as a station-class structure using local feedstock and established techniques, plus imports for specialty components.  
- **Phobos/Deimos:** Their development remains open: mining outposts, in-place conversion, or other production roles may be evaluated independently. Long-duration drift of a moon toward L1 is not required for this magnetosphere path; any such movement would need a separate higher-capability architecture and mission assessment.  
- Field pre-charge and curvature-ramp timelines appear in system-expansion protocol material (hours to days for coil energization).  
- Full multi-phase construction sequence, labor/AI Manager tasking, ownership (e.g. local Development Corporation vs specialized authority), and depot roles at L1 remain incomplete.  
- **No blueprint / operational data** for this structure is known in-repo yet; classify as station-class capital structure until a blueprint review says otherwise.

---

## Operating Modes and Degraded-Power Behavior (OPEN)

An earlier proposal suggested a reactor `low_power_sustain` mode that would reduce fuel consumption and electrical output while preserving enough power for the superconducting-magnet cryocoolers during a fuel-supply disruption. This is retained as an **unresolved operating concept**, not an approved reactor requirement.

The current magnetosphere direction does not yet define a specific reactor design, fuel cycle, normal or minimum power load, cryocooler demand, or redundancy strategy. The related August 2026 schema task proposed generic per-mode rate multipliers, but the current code has no shared operational-data mode parser or generic multiplier consumer, and mode representations differ among existing models. The proposed schema change therefore must not be assumed to be the correct solution.

Before specifying degraded operation, establish the reactor and magnet system's actual operating loads, safe minimum generation, thermal/cooling requirements, fuel interruption behavior, and redundancy. Then choose a representation appropriate to that equipment; a generic multiplier mechanism is only one possible approach.

---

## Explicitly OPEN (Do Not Invent)

- Target magnetic field strength (Tesla). NASA workshop language used a 1–2 T class dipole; the game never locked a number.  
- Total mass of the shield structure.  
- Continuous or peak power requirement (MW/GW).  
- Numeric capital cost.  
- Detailed construction staging, ownership, and AI Manager scoring weights.  
- Fail-safe behavior under extreme solar events (gameplay event concepts exist; design rules do not).  
- Whether Venus receives a parallel or later installation of the same technology family.  
- Exact structure blueprint, ports, and operational-data schema (none known yet).

---

## Relation to Other Systems

- **Mass-driver / ballistic corridor** — shield is a hard gate before high-throughput injection.  
- **Modular orbital panel swarms** — complementary (insolation, optional energy beaming); not a replacement.  
- **Cycler logistics** — outer-system hydrogen and feedstock still required for early terraforming chemistry; the shield does not remove that need.  
- **Local production preference** — once the atmosphere is retained, continuous emergency imports can stop; local chemical loops become sustainable.  
- **Station construction options** — moon outposts, in-place conversion, and local orbital stations are candidate industrial bases that may feed magnetosphere construction; no single Phobos/Deimos development option is locked in, and moon relocation is not required.

---

## Relation to Protection Classes & Local Shielding

These three concepts operate at different scales and serve different purposes. They are **not** substitutes for one another.

| Concept | Scale | Purpose | What it covers |
|---------|-------|---------|----------------|
| **Planetary Protection Classes (PPC)** | Planetary / governance | Biological contamination risk management and extraction rights | Whether a body has life (complex or microbial), what extraction limits apply, which authority governs |
| **Local habitat shielding** | Habitat / personal safety | Radiation and decompression protection for individual structures | Regolith berms, lava tubes, pressurized domes, structural integrity — protects inhabitants from local environment |
| **Artificial magnetosphere** | Planetary / atmospheric retention | Retaining a rebuilt atmosphere against solar-wind stripping at L1 | Superconducting dipole shield; enables long-term atmospheric permanence; prerequisite for high-throughput gas injection |

### Key distinctions

- **PPC does not provide radiation protection.** Protection classes govern biological contamination and extraction governance. They say nothing about how inhabitants are shielded from stellar or cosmic radiation.
- **The artificial magnetosphere does not replace habitat shielding.** The L1 dipole retains the planet's atmosphere; it does not protect individual habitats from radiation, micrometeorites, or explosive decompression. Local shielding remains required regardless of magnetosphere status.
- **Habitat shielding requirements are determined by the local physical environment and occupancy requirements, not by PPC classification alone.** PPC governs biological contamination and permitted activities; it does not specify radiation shielding for inhabitants.

### Cross-links

- Protection class hierarchy and governance: **[Planetary Protection & Environmental Governance](planetary_protection_environmental_governance.md)**
- StarSim procedural generation and CelestialBody model contracts: **[StarSim Procedural Generation](../design/starsim_and_protection_classes.md)** (path may vary; see astronomy/design indexes)
- Local habitat construction options (lava tubes, regolith berms, pressurized domes): **[Surface Habitat Options](surface_habitat_options.md)**

### OPEN

- Whether PPC status influences additional biological containment or barrier requirements (for example, on Class-1 bodies near biospheres) is undecided. This concerns biological protection, not radiation shielding for inhabitants.
- Whether the artificial magnetosphere's Tier 2 (EM-core) retrofit provides any secondary radiation attenuation for surface habitats is undecided. Do not assume it does.

---

*This page consolidates recovered design intent from lore, SOP, atmospheric-maintenance, electromagnetic-power tier, prior Gemini session material, and 2026-11 owner direction on preferred L1 station/structure form and sequencing. Quantitative gaps remain OPEN. Cross-check against frozen documentation and any still-local JSON or task files before promoting any part to ESTABLISHED INTENT.*