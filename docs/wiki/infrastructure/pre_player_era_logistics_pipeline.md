# Pre-Player Era Logistics Pipeline

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-03  
> *Audit Summary:* Expanded specification covering autonomous trade corridors, bootstrapping mechanics for unstaffed resource nodes and extraction fleets, transit decay / delta-v expenditure equations, and depot warehousing. Code implementation pending or unverified as of audit baseline.

In the Pre-Player Era, humanity lacks pre-existing deep-space cyclers or heavy tugs. Earth, Luna, and L1 are foundational priorities, while Earth, Mars, and Venus are core worlds for which some form of presence is intended. The form, scale, timing, and supporting infrastructure are adaptable. This page records a candidate logistics and infrastructure buildout approach; its detailed depot, shipyard, fleet, Mars, and Belt paths must not be treated as a universal mandatory sequence. The AI Manager evaluates which investments are needed and worthwhile after the foundational objectives, preserving real dependencies within whichever approach it selects. This document describes intended backend simulation systems: mass-balance equations, autonomous route scheduling, and transit logistics that may operate prior to player intervention.

> **Cross-link:** For the downstream ISRU fabrication chain that consumes pre-player-deployed structural materials and propellant, see **[ISRU Fabrication Chain](../technical/isru_fabrication_chain.md)**.  
> **Cross-link:** Atmospheric composition targets and extraction-rate ceilings are governed by **[Atmospheric Harvesting](atmospheric_harvesting.md)**, which constrains all Venusian-skim and Titan-atm-harvest yield equations used throughout this document.  
> **Cross-link:** All planetary extraction operations, including pre-player unstaffed nodes, must respect the caps defined in **[Planetary Protection & Environmental Governance](planetary_protection_environmental_governance.md)**.

---

## 1. Core Engineering Constraints

* **Construction vs. Operation:** Building a station requires localized or imported mass, heavy equipment, and dedicated staging phases. Stations cannot be "spawned" or instantly toggled into existence.
* **The Sol Launch Bottleneck:** Ships departing Earth's gravity well face extreme mass-penalty constraints. An L1 Depot, a second depot near LEO, and main station / shipyard infrastructure are candidate ways to reduce outbound craft fuel overhead. Their timing, necessity, scale, and sequence should be evaluated against the actual operating objectives and available alternatives.
* **The Venus-Luna Chemical Feedback Loop:** 
  * Luna provides structural silicates, metals, and water ice ($\text{H}_2\text{O}$) in its Permanently Shadowed Regions (PSRs), but lacks carbon and nitrogen.
  * Venusian atmospheric skimming provides Carbon Dioxide ($\text{CO}_2$) and Nitrogen ($\text{N}_2$).
  * Combining Venusian $\text{CO}_2$ with Lunar $\text{H}_2$ via the Sabatier reaction ($\text{CO}_2 + 4\text{H}_2 \rightarrow \text{CH}_4 + 2\text{H}_2\text{O}$) synthesizes **Methalox ($\text{CH}_4/\text{LOX}$) propellant** for the Heavy Lift Transport (HLT) fleet and provides nitrogen/oxygen breathing mixes for habitats.

Note: for the initial Luna test profile, early CH4 and N2 prefer Earth imports; this Venus-Luna Sabatier loop is a later/alternate option, not required to start Luna ops.
  
> *Note:* for the initial Luna test profile, early CH₄ and N₂ prefer Earth imports; this Venus-Luna Sabatier loop is a later/alternate option, not required to start Luna ops.

---

## 2. Sol Bootstrap Dependencies and Expansion Options

### Owner-confirmed Luna fuel and infrastructure corrections — 2026-12-04

The initial Luna precursor and first-human-mission profile uses Earth imports for N₂ and CH₄. Venus and Titan harvesting are later programs, not early Luna supply assumptions:

- The first human mission begins PSR ice mining. Water extracted from the ice is processed and electrolyzed to produce H₂ and O₂.
- Lunar H₂/O₂ production supports hydrolox production for the planned Luna-built transport system. That transport capability works with mass-driver infrastructure to move lunar-produced materials toward L1, reducing methane consumption for bulk lunar export.
- Local methane production comes later: HLT Mk2 is developed for Venus harvesting, bringing CO₂ and some N₂ to Luna. Venusian N₂ is supplemental; the base must not assume it supplies the full nitrogen requirement. CO₂ combines with PSR-derived H₂ through the Sabatier reaction to produce CH₄ and water.
- HLT Mk3 is developed later for Titan harvesting, bringing hydrocarbons and N₂. Titan supply is not a precursor or first-human-mission prerequisite.
- The crew's arrival begins PSR mining; robotic lava-tube sealing, manufacturing, and other industrial work continue alongside crew operations where dependencies permit.

The previously documented orbital infrastructure path is **L1 Depot → identical near-LEO Depot → L1 shipyards**. Treat this as a candidate buildout path, not a newly reaffirmed universal requirement after the Earth/Luna/L1 foundations. The AI Manager should evaluate whether and when each capability is worth its cost; actual prerequisites still apply within a selected plan.

### Candidate logistics buildout: Luna foothold and L1 Depot
* **Heavy Lift Transports (HLTs):** Early starship-type craft handle initial lifts from Earth to Low Earth Orbit (LEO) and Luna.
* **Luna Surface Industry:** Primary mining and refining of structural materials and PSR water ice.
* **HLT Mk2 Venus harvesting:** Arrives sometime after the Luna base is inhabited and PSR mining has begun, while Luna buildup continues. Delivers CO₂ for full-scale lunar methane synthesis and some supplemental N₂. Full-scale lunar methane production requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂ for the Sabatier reaction. The Mk2 launch timing remains OPEN — it is not gated on L1 Depot construction. Depot fuel supply during construction logistics benefits from hydrolox-assisted transport: Luna-based transports planned on hydrolox while available, an availability choice that reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2.
* **HLT Mk3 Titan harvesting:** A later Earth-led program. Its early supply stage supports Luna before Mars orbital depots and the core cycler loop are operational. Once Mars orbital depots and the core cycler loop are running, the Saturn/Titan buildout expands like the Venus industrial buildout: establish local infrastructure, scale to multiple persistent planetary-system harvesters, and use cyclers to deliver harvested gases to Mars orbital depots. Titan supplies N₂, hydrocarbons, and other recoverable constituents; no deployment window, fleet size, or throughput is fixed.
* **Fuel & Life Support Production:** Import early N₂ and CH₄ from Earth. PSR ice mining begins with the first human mission; water processing/electrolysis supplies H₂/O₂ and supports later hydrolox production for Luna-built transport working with mass-driver infrastructure. After habitation and the start of PSR mining, HLT Mk2 delivers Venus CO₂ for full-scale lunar methane production (which requires both Mk2 and PSR-derived H₂) and local HLT refuelling; its launch timing remains OPEN and is not tied to L1 Depot construction. Depot fuel supply during construction logistics benefits from hydrolox-assisted transport: Luna-based transports planned on hydrolox while available, an availability choice that reduces early methane demand during depot build-out (with mass drivers). Methane refuel service at depots depends on the methane production chain being online; a hydrolox-assisted construction path does not require Mk2. Titan hydrocarbons/N₂ from the later HLT Mk3 program first support Luna and later feed the Saturn/Titan-to-Mars orbital-depot supply loop through cyclers. Earth exports continue to fill deficits at a cost.
* **Candidate depot sequence:** One previously documented approach establishes the L1 Depot using Luna-sourced bulk industrial output and Earth-sourced specialized/high-tech imports as needed; it then builds an identical depot near LEO for Earth-side launch, refueling, and staging, followed by L1 shipyards. The AI Manager should evaluate this investment path rather than assume every stage is mandatory in every scenario.

### Candidate near-LEO depot, main station / shipyard, and fleet scaling
* **Main Station / Shipyard Construction:** Built as orbital installations using Luna-sourced bulk materials and specialized/high-tech imports from Earth as needed; the L1 Depot and near-LEO Depot provide the required fuel and staging support.
* **Capital Craft Manufacturing:** L1 shipyards provide the industrial capacity to construct specialized **Heavy Tugs** and deep-space **Cyclers**.

### Mars System Access (options — not a single script)

Mars access is scored as a set of options. Ranking depends on craft class and technology available at the time. Full option set: **[Station Construction Options](../engineering/station_construction_options.md)**.

**L1 infrastructure sub-options (also in Station Construction Options):**
* **Compact L1 magnetic shield station** (~1–2 MW class) — early / pre-settlement option; deploy before high-throughput atmospheric work.
* **Modular octagonal CNT panel array at L1** (later, mid-to-late phase) — dual-role concept: local power generation for station systems + light reflection / concentration toward the surface; modular frame with interchangeable infill is DIRECTION / design candidate.

* **Preferred early path (Luna-parallel, no tug required):** L1 builds cycler(s) with HLT support craft; lean mining outpost on one moon in place (survey first; hollowing not required); stand up a separate Mars orbital depot (seed propellant on early trips); station and surface follow. Mk-I / HLT work is in-place only.
* **Heavier in-place options:** Hollow and fit a moon as station/depot in natural orbit when that intent scores better (still no relocation under Mk-I).
* **Tug-class path (when that technology exists):** A later heavy tug class may capture, hollow, and optionally reposition small bodies or (at higher tier) work Phobos/Deimos more aggressively, including slag-engine use of hollowing waste. Valid option — not required for first access.
* **Import / pure orbital assemble:** Station or major modules from L1 assembled in Martian orbit when local feed is slow or capacity at L1 is abundant.

No single Mars access sequence is mandatory. The AI Manager may select, combine, defer, or revisit options as cyclers, tugs, and industrial capacity change.

### Belt Expansion & Asteroid Repositioning (options)
* **Belt Operations:** Heavy tugs move into the Asteroid Belt to capture and route raw asteroids.
* **No-Moon Structural Anchoring:** Asteroids are repositioned into orbit around moonless bodies (such as Venus, Eden, and System B) to act as physical structural anchors for permanent AWS/WS stations.
* **Cycler network development:** Establish and expand regular cycler routes as justified by demand, available craft, fuel, and industrial capacity. No single final network topology or completion point is prescribed.

---

## 3. Automated Trade Corridors & Cycler Route Scheduling

Prior to player intervention, autonomous trade corridors execute continuous mass transfers between source nodes (Luna, Venusian skimmers, Belt asteroids) and destination depots (LEO, L1, Mars-orbit hubs) on fixed orbital schedules. The simulation resolves these routes through an internal **CyclerRouteScheduler** backend that computes departure windows, transit durations, and cargo manifests at each simulation tick.

> **Grounding Note:** All corridor repeat periods, transfer efficiencies, and orbital parameters in this section are **[PROPOSED / PLACEHOLDER]** estimates derived from standard orbital mechanics (Hohmann transfers, delta-v budgets, synodic periods). They have not been validated against game constants or architecture specs. The section describes the intended design framework rather than game-canonical values.

### 3.1 Orbital Cycler Topology

Each corridor links two bodies via a Hohmann or patched-conic transfer orbit with a configurable repeat period $T_{\text{cycle}}$. Corridor class defines the tug class assigned:

| Corridor Class | Source | Destination | Tug Class | Repeat Period (typical) | Grounding |
|---|---|---|---|---|---|
| Core-Sol-1 | Earth LEO | Luna | HLT-Mk-I | 73 h | **[PROPOSED / PLACEHOLDER]** — Hohmann transfer period from LEO to Luna; derived from orbital mechanics, not game constants |
| Core-Sol-2 | LEO | Venus Skim Depot | HLT-Mk-II | 584 h | **[PROPOSED / PLACEHOLDER]** — Earth-Venus Hohmann transfer period; derived from orbital mechanics |
| Deep-Luna-1 | Lunar Surface | L1 Fuel Depot | Heavy-Tug Mk-I | 14 d | **[PROPOSED / PLACEHOLDER]** — Luna-L1 transfer period estimate; not game-validated |
| Mars-Shot-1 | L1 Fuel Depot | Phobos Transfer Orbit | Heavy-Tug Mk-III | 26 mo | **[PROPOSED / PLACEHOLDER]** — Earth-Mars synodic period Hohmann transfer; derived from orbital mechanics |
| Belt-Raid-1 | Main Belt Capture Point | Eden System Anchor | Heavy-Tug Mk-V | ~3.2 yr | **[PROPOSED / PLACEHOLDER]** — inner-belt to outer-system transfer period estimate; not game-validated |

### 3.2 Departure Window Resolution

A departure window $W_i$ for corridor $C$ opens when:

$$
\Delta\theta(t) = \left| \lambda_{\text{dep}}(t) - \lambda_{\text{arr}}(t) - \Delta\theta_{\text{Hohmann}} \right| < \epsilon_{\text{window}}
$$

where $\lambda$ is the body's ephemeris longitude, $\Delta\theta_{\text{Hohmann}} = n \cdot \Delta t_{\text{transit}} / 2$ (with $n$ revolutions), and $\epsilon_{\text{window}}$ is the phasing tolerance (design-baseline: 0.5°) — **[PROPOSED / PLACEHOLDER]** phasing tolerance derived from orbital mechanics; not game-validated.

### 3.3 Autonomous Manifest Scheduling

The **AutonomousManifestResolver** assigns cargo to each scheduled departure in reverse-priority order:

1. Propellant (Methalox) — highest priority, enables all subsequent transit
2. Structural silicates and refined metals
3. Biosphere seed stock and PSR-derived water
4. Volatile synthetics (NH₃, CH₄ from Sabatier off-gas)
5. Spare components for station construction

No player-facing interface governs these assignments; manifests resolve via a greedy knapsack solver constrained by tug $I_{\text{sp}}$, dry mass $m_d$, and departure window width.

---

## 4. Bootstrapping Mechanics

Unstaffed resource nodes deploy autonomously during the pre-player era, scaling extraction capacity from zero toward an asymptotic design throughput defined by infrastructure availability.

> **Grounding Note:** All numerical coefficients, thresholds, and rate equations in this section (deployment efficiency $\alpha_k$, attrition rate $\lambda_k$, scaling exponent $\beta_k$, fill thresholds) are **[PROPOSED / PLACEHOLDER]** values derived from economic bootstrap modeling and logistics simulation frameworks. They have not been validated against game constants or architecture specs.

### 4.1 Unstaffed Resource Node Deployment

Each unstaffed node type deploys at a rate $\dot{N}_{\text{deploy}}$ governed by upstream material availability:

$$
\dot{N}_{\text{deploy},\,k}(t) = \alpha_k \cdot \min_j \left( \frac{M_{\text{avail},\,j}(t)}{m_{\text{per-node},\,k,\,j}} \right) \cdot e^{-\lambda_k t}
$$

* $k$: node class (Luna-Miner Mk-I, Venus-Skim-Vessel, Belt-Capture-Barge)
* $\alpha_k$: deployment efficiency coefficient
* $j$: upstream resource index (Methalox, silicates, PSR-water)
* $m_{\text{per-node},\,k,\,j}$: mass of resource $j$ consumed per node $k$ deployment
* $\lambda_k$: attrition / failure rate for early node deployments

### 4.2 Automated Extraction Fleet Dynamics

Extraction fleet throughput at node $k$ evolves as:

$$
Y_k(t) = Y_{\text{design},\,k} \cdot \left( 1 - e^{-\beta_k \cdot N_{\text{deployed},\,k}(t)} \right) \cdot \eta_{\text{infrastructure},\,k}(t)
$$

* $Y_{\text{design},\,k}$: design-baseline throughput for node type $k$ (kg/s)
* $\beta_k$: scaling exponent for fleet density effects
* $\eta_{\text{infrastructure},\,k}(t)$: infrastructure availability ratio (0–1), reflecting upstream depot fill states and tug fleet health

### 4.3 Autonomous Depot Warehousing

Each depot maintains a fill level $F_d(t)$ updated per tick by incoming cargo minus outbound dispatch:

$$
F_d(t+\Delta t) = F_d(t) + \sum_{\text{in}} \frac{Q_{\text{cargo},\,\text{in}}(t)}{\rho_{\text{resource}}} - \sum_{\text{out}} \frac{Q_{\text{dispatch},\,\text{out}}(t)}{\rho_{\text{resource}}}
$$

Depots trigger autonomous restock requests when $F_d < F_{\text{threshold}}$ and issue cargo manifests to the **AutonomousManifestResolver** (Section 3). Design-baseline fill thresholds:

| Depot Location | Propellant Threshold | Structural Threshold | Biosphere Seed Threshold | Grounding |
|---|---|---|---|---|
| LEO | 60% | 40% | — | **[PROPOSED / PLACEHOLDER]** — depot restock thresholds from logistics simulation baseline; not game-validated |
| Earth L1 | 80% | 50% | 30% | **[PROPOSED / PLACEHOLDER]** — L1 depot thresholds; derived from mission reserve practices |
| Lunar Surface Depot | 70% | 60% | 20% | **[PROPOSED / PLACEHOLDER]** — Luna depot thresholds; not game-validated |
| Mars Transfer Hub | 75% | 55% | 40% | **[PROPOSED / PLACEHOLDER]** — Mars hub thresholds; not game-validated |

---

## 5. Systemic Cargo Loss, Transit Decay & Delta-V Budgeting

Transit between nodes is subject to deterministic mass-loss mechanisms that the simulation resolves as fractional depletion of each dispatched cargo parcel.

### 5.1 Transit Decay Model

Cargo mass $m_c$ arriving at destination after transit time $\Delta t_{\text{transit}}$:

$$
m_c(t+\Delta t_{\text{transit}}) = m_c(t) \cdot e^{-\delta \cdot \Delta t_{\text{transit}}} \cdot (1 - \lambda_{\text{loss}})
$$

* $\delta$: continuous transit-decay rate (design-baseline: 10⁻⁶ s⁻¹ for volatile losses, 0 for structural mass) — **[PROPOSED / PLACEHOLDER]** decay rate estimate; not game-validated
* $\lambda_{\text{loss}}$: one-time transit loss fraction per corridor segment (e.g., docking error, cargo-handling spill) — **[PROPOSED / PLACEHOLDER]** loss fraction estimate; not game-validated

### 5.2 Delta-V Expenditure Formula

Each tug leg consumes propellant governed by the Tsiolkovsky equation:

$$
\Delta v = I_{\text{sp}} \cdot g_0 \cdot \ln\left(\frac{m_{\text{wet}}}{m_{\text{dry}}}\right)
$$

Available delta-v margin for leg $\ell$ on corridor $C$:

$$
\Delta v_{\text{margin},\,\ell} = \Delta v_{\text{capable}} - \left( \sum_{i=1}^{n_{\text{burn}}} \Delta v_{\text{burn},\,i} + \Delta v_{\text{target-insertion}} + \Delta v_{\text{budget-reserve}} \right)
$$

* $\Delta v_{\text{capable}}$: tug class maximum delta-v (design-baseline values by tug Mk-class in the tug-class configuration table) — **[PROPOSED / PLACEHOLDER]** derived from spacecraft propulsion design; not game-validated
* $\Delta v_{\text{burn},\,i}$: individual impulse burn on leg $\ell$ (transit-phase, correction, insertion) — **[PROPOSED / PLACEHOLDER]** burn estimate; not game-validated
* $\Delta v_{\text{target-insertion}}$: target-body capture / orbital insertion burn — **[PROPOSED / PLACEHOLDER]** insertion delta-v estimate; not game-validated
* $\Delta v_{\text{budget-reserve}}$: contingency reserve (design-baseline: 15% of total budgeted $\Delta v$) — **[PROPOSED / PLACEHOLDER]** reserve margin standard; not game-validated

### 5.3 Transfer Efficiency Metric

Round-trip transfer efficiency for corridor $C$ with $N_s$ segments and per-segment loss $\lambda_i$:

$$
\eta_{\text{transfer},\,C} = \frac{\sum_{k=1}^{N_{\text{roundtrips}}} m_{\text{arrived},\,k}}{\sum_{k=1}^{N_{\text{roundtrips}}} m_{\text{dispatched},\,k}} = \prod_{i=1}^{N_s} (1 - \lambda_i)
$$

Design-baseline transfer efficiencies by corridor class:

| Corridor Class | One-Way $\eta_{\text{transfer}}$ | Round-Trip $\eta_{\text{transfer}}^2$ | Grounding |
|---|---|---|---|
| Core-Sol-1 (LEO → Luna) | 0.96 | 0.922 | **[PROPOSED / PLACEHOLDER]** — transfer efficiency estimate from cargo loss models; not game-validated |
| Core-Sol-2 (LEO → Venus) | 0.94 | 0.884 | **[PROPOSED / PLACEHOLDER]** — Venus corridor efficiency; not game-validated |
| Deep-Luna-1 (Lunar Surface → L1) | 0.97 | 0.941 | **[PROPOSED / PLACEHOLDER]** — Luna-L1 efficiency estimate; not game-validated |
| Mars-Shot-1 (L1 → Phobos TOI) | 0.91 | 0.828 | **[PROPOSED / PLACEHOLDER]** — Mars corridor efficiency; not game-validated |
| Belt-Raid-1 (Belt → Eden Anchor) | 0.88 | 0.774 | **[PROPOSED / PLACEHOLDER]** — belt-to-outer-system efficiency; not game-validated |

### 5.4 Delta-V Gating of Corridor Availability

A corridor $C$ becomes transit-available at the earliest tick where all required tug class capacities satisfy:

$$
\Delta v_{\text{margin},\,C} \geq \Delta v_{\text{mission-min}} + \Delta v_{\text{budget-reserve}}
$$

If this condition is not met (e.g., insufficient depot fill state for propellant resupply), the corridor remains **idle** in the simulation and does not generate cargo inflow or manifest scheduling events.

---

## 6. Cross-Reference & Governance Summary

| Specification | Relation to This Pipeline |
|---|---|
| [ISRU Fabrication Chain](../technical/isru_fabrication_chain.md) | Downstream consumer of pre-player-deployed structural materials and propellant |
| [Atmospheric Harvesting](atmospheric_harvesting.md) | Source for Venusian skimming yield equations used in Section 4 |
| [Planetary Protection & Environmental Governance](planetary_protection_environmental_governance.md) | Caps on all pre-player extraction, including unstaffed node deployment ceilings |

---

*Last updated: 2026-11-03 — pipeline expanded with trade corridors (Section 3), bootstrapping mechanics (Section 4), transit decay / delta-v equations (Section 5)*

## Candidate depot economics and parallel vehicle development (2026-12-04; scope clarified 2026-12-31)

The L1 Depot, an identical near-LEO Depot, and lunar methane-production program are one previously described investment path for reducing Earth-export and cislunar logistics costs; they do not eliminate Earth imports. Earth remains a paid fallback for resources and components that local/remote supply cannot provide. Under this candidate path, Luna's infrastructure focus may shift toward L1 shipyards after both depots are operational and methane production is ramping up, while Earth develops HLT Mk3 and Titan remote harvesters in parallel. Cyclers and tugs are further investments to evaluate. Their value, timing, fleet size, and sequence should be determined by actual demand, costs, technology, and alternatives rather than assumed as mandatory milestones.
