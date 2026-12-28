**Status:** Intent / tuning guide (not locked campaign script)  
**Last updated:** 2026-10-16  

> **Engineering Ground Truth:** All Sol core buildup, L1/Luna logistics, and Mars foothold operations must conform to the Pre-Player Era dependency chain in [Station Construction Options](../wiki/engineering/station_construction_options.md). No spawning, instant toggle, or non-physics-based construction is permitted. All outer-system routes require Mars cycler hub relay.

This document records the **preferred early Sol dependency chain**, how **Mars becomes solvent as a trade hub**, and a **candidate player-entry window** after reconnection toward Eden. Test modes may use prescripted Sol, free AI build, or hybrid; the goal is an AI Manager that can run the game. Thresholds and exact timing remain in flux.

Related:
- Agent doc priority when older plans conflict: `docs/architecture/ai_manager/AGENT_READING_ORDER.md`
- Terraforming (downstream of this spine): `docs/gameplay/terraforming.md`
- Footholds / LDC: `docs/architecture/ai_manager/FOOTHOLD_PLANNER_ARCHITECTURE.md`
- Pre-player NPC markets: `docs/architecture/ai_manager/NPC_INITIAL_DEPLOYMENT_SEQUENCE.md`
- Snap intent: `docs/storyline/02_crisis_mechanics.md`
- Physics / AWS intent: `docs/storyline/05_physics_topology.md`

---

## 1. Core dependency chain (preferred order)

1. **Luna** — Footholds, industry, Earth-linked activity (LDC, science/facility customers).
2. **Earth–Moon L1 Depot** — First depot, built primarily from **Luna bulk materials** with custom electronics and specialty gear imported from Earth.
3. **Near-LEO Depot** — Second depot, built to the L1 Depot's design and serving the Earth-side launch/refueling/staging role.
4. **L1 shipyards** — Built after both depots; the critical shipbuilding bottleneck.
5. **Hard gate:** **No shipyards → no Mars / Venus expansion.** Large **cyclers** and **tugs** are built at the shipyards.
5. **Tugs + cyclers** enter service.
6. **Phobos & Deimos** — Tug hollows and uses **slag propellant** to reposition; **cyclers** deliver equipment to finish **station / depot** conversion.
7. **Tug next mission:** asteroid belt — find **Phobos/Deimos-class** bodies and move them to **Venus** (same hollow → slag-move → cycler outfitting pattern).
8. **Three station/depot locations online** → **cyclers begin normal rotation** among the **core worlds**.
9. **After core loop is up:**
   - **Mars surface operations** start
   - **Venus atmospheric extraction** at scale
   - Optional **Venus high-altitude settlement**
10. **Further flexible legs** (examples): Mars→Saturn/Titan, Mars→Ceres (belt outpost), Psyche-style core-remnant mining — traffic **flows toward Mars**.

**Terraforming** (atmospheric programs, Seeds, brute-force packages) is **later still**: after cycler capacity and preferred feedstock paths exist, and under real Development Corp **GCC** budgets. See `docs/gameplay/terraforming.md`.



## Luna build baseline and parallel execution — owner clarification, 2026-12-27

The Luna construction program is **mostly fixed at the architectural level** and should be treated as the baseline for planning. This is not a mandate to run every mission in one serial queue. Precursor 1 establishes the tank-farm/industrial foundation, including ISRU-supported protective shells around the tank farm. Precursor 2 establishes the lava-tube settlement setup and carries the third fission unit. The first human mission brings the PSR ice-mining capability; mining begins with the crew, while robotic construction continues.

The main 3D printer produces I-beams for the solar-panel support array and regolith-derived panels primarily for lava-tube construction. Whether that printer and the additional solar farm belong in Precursor 1 or are deferred together to Precursor 2 remains under the active power audit. Do not treat either allocation as settled until that audit resolves whether Precursor 1 needs the additional solar generation online.

The expected crew-transport pattern uses two human-rated craft together at Luna for recurring crew rotations and resupply. The precursor craft and methane tanker are reusable Earth–Moon logistics vehicles: they return to Earth, are serviced, and fly additional cargo missions. Lunar ISRU supplies LOX; methane is initially imported by tanker and is expected to transition toward local production later.

Lunar PSR water supports hydrogen production and hydrolox for lunar-built material transports. Hydrolox transports and mass drivers provide the lunar export path for materials used to construct the **L1 Depot first, the identical near-LEO Depot second, and L1 shipyards after both depots**. Local methane production is not a prerequisite for depot construction. Methane production development, PSR mining, Venus atmospheric harvesting, lunar exports, and depot construction may overlap where their actual dependencies permit.

The governing rule is **fixed strategic objectives with concurrent mission plans**: missions express prerequisites and resource needs, not a universal start-to-finish order. The AI Manager coordinates parallel plans and shared assets without waiting for unrelated broad missions to finish.

---

### Equipment allocation notes (2026-12-27)

- **Early general printer:** one `3d_printed_fabricator_mk1` produces I-beams, panels, and mixed structural pieces. Its P1-versus-P2 placement remains **OPEN** pending the power audit; the additional solar farm's placement/timing follows that audit as well.
- **Later industrial printer:** `planetary_i_beam_printing_unit` is dedicated to mass production of I-beams when demand is continuous. It is later capability, **not part of Demo, P1, or P2**.
- **Large-format construction printer:** `regolith_shell_printer_mk*` is a separate boom-mounted construction printer. Its first job is protective tank-farm shells, but its intended role is broader than tanks. The current working name/ID rename is **PENDING**; do not invent a final name in this edit.
- **Craft and early surface power are distinct from the settlement grid:** RTG is craft backup. Hull solar is for craft that do not enter an atmosphere; use a deployable solar wing where hull solar is inappropriate. HLT hop/return uses battery power. At the surface, fitted hull solar plus **4× compact solar panels on the craft frame** provide the initial boost until fission is deployed.
- **Owner-confirmed settlement fission allocation:** P1 receives the second fission unit and P2 the third. The Prototype retains RTG standby and the compact-frame solar bridge. Mission manifests/profiles remain drafts and may lag this intent; do not change the allocation to match older `solar_primary` profile text.

- **P1 minimum:** PVE + TEU (gas conversion as needed), surface tank farm, partially filled/inflated tanks, protective shells printed around them, and enough power to run that chain. P1's source is the second fission unit; hull solar + 4× compact frame panels are the early surface bridge. A settlement solar farm and the general fabricator are not P1 minimum requirements; they may move together to P2 after the power audit.
- **Tank-shell order:** deploy inflatable tanks → partially fill/inflate them through the PVE/TEU process chain → print protective shells around the filled tanks. Raw regolith is the bootstrap fallback; finer, consistent feed with large particles/volatiles removed is preferred, and depleted/processed feed improves print quality but is not mandatory.
- **P2 tube tank farm:** print the mounts on P2; carry Mk1 multi-purpose cryo tanks (including N₂) as cargo and move them into the farm after mounts are printed. Full tube sealing is later work, not a P2 success criterion.

## 2. Why Mars does not stay "broke"

Branch and core volume move through **Mars** (orbit, then surface markets as they mature). Mars becomes a **large trade hub**: handling, storage, trade, services generate **revenue**. That revenue funds solvent demand so Venus and other suppliers keep exporting.

Without hub economics, Mars cannot pay, Venus throttles export, and resource flow stalls. **Mars-as-hub is the intended mechanism that keeps the chain alive.**

Early solvent demand before the hub matures comes mainly from **Earth → LDC (USD)** (research, facilities, housing, Earth supply purchases + freight), not from unpaid terraforming fantasy orders.

---

## 3. Money and goods (short)

| Mechanism | Role |
|-----------|------|
| **GCC** | Foothold / Development Corp budgets; LDC is early sponsor and mint |
| **USD** | Corps dealing with Earth; Earth freight/trade; corps may use USD between themselves when useful |
| **USD≈GCC peg at start** | Bootstrap familiar costs; peg removed later |
| **Virtual ledger** | NPC corps can transfer goods without a GCC market print; guides what the Manager can sustain — must **not** invent infinite unpaid demand |
| **NPC banks** | Possible Earth-like clearing/credit; detail out of scope for now |
| **Local currencies** (e.g. Martian dollar) | Possible later; out of scope now |

**Rule of thumb:** no solvent buyer → Venus does not export at scale. Ledger shows feasibility; **GCC/USD** makes commitments real.

### Logistics corps (AstroLift and others)

**AstroLift** is the primary early logistics corporation for **Earth ↔ Luna / Sol core freight** (and related depot traffic). Other logistics NPC corps may operate on the same rules.

- Earth-linked purchase/sell legs and shipping are generally **USD**; shipping cost is real.
- Core-world and later branch freight may be **GCC** or mixed once Sol markets mature.
- AI Manager posts demand and routes cargo via logistics corps and cyclers when players do not fill hauls.
- Players may compete on the same lanes (contracts, owned transports) without replacing the NPC backbone.
- Large cyclers and tugs still depend on the **shipyard gate**; AstroLift does not bypass "no shipyard → no Mars/Venus expansion."

Detailed corp charters and fleet lists are out of scope here; intent is a named logistics layer so agents do not invent anonymous free shipping.

---

## 4. Pre-player and AI Manager test modes

Pre-player: **only NPCs and automated/cycler logistics** fill orders. Purpose includes **tuning** — real markets, observable history, adjust AI Manager behavior.

Modes (all valid to try; none is the sole final path):

- **Prescripted Sol buildout** — training data / controlled spine  
- **Free build** — Manager builds Sol → Eden → faces Snap → continues  
- **Hybrid** — Sol scripted; Manager owns Eden and Snap response  

**Goal:** build an AI Manager that can **manage the game**, not freeze one campaign script.

---

## 5. Candidate player entry (not a fixed date)

There is **no locked calendar** for first player login. **Working intent:** players enter after **Sol core buildout** and the **reconnection effort toward Eden** is underway (AWS path), so the universe already has markets, routes, and a frontier.

### 5.1 Reconnection sequence (intent)

1. **AWS built on the Sol side** — opens an artificial link toward Eden.  
2. **Stabilization sats deployed on the Eden side** — first presence; **unknown** what they find.  
3. **Scout ships** — survey the system; classify condition (see Eden bands below).  
4. **Tug** — targets the **original Wormhole Station (WS)** in Eden space.  
5. **WS must be moved** to the **new artificial wormhole opening** and **reconfigured to serve as the AWS** that maintains the link.  
6. **System B** (and further exploration) — plenty for players: survey, salvage, logistics, claims, support tug/AWS work, parallel frontiers.

One-sided open + sats-only exit remains **fragile** until the far-side AWS (reconfigured WS) is online; mass limits, counterbalance, and **EM** still apply.

### 5.2 Eden condition bands (from pre-Snap settlement)

Post-survey state depends on **how far Eden was settled and how closed its loops were** under pre-player AI/NPCs before the Snap (thresholds in flux):

| Band | Character |
|------|-----------|
| **Ghost** | Import-reliant / broken loops — stalled or dead infrastructure |
| **Remnant** | Survival-focused, limited growth |
| **Expanding** | Closed loops, local industry, still developing |

Reconnection **reveals** that history; it does not auto-repair it.

### 5.3 Tutorial mode and first player loop (intent)

There is no locked onboarding script, but the working first steps are:

1. **Spawn** at a player-chosen open **Development Corporation foothold** base (tutorial mode teaches basics at that location).
2. Receive **basic harvest equipment** appropriate to what that body/base supports.
3. **Harvest** local resources.
4. **Process** those resources.
5. **Build basic items** — upgrade personal equipment and/or **sell** on the local market.
6. After that ladder, normal play opens: haul, contracts, wider Sol routes, and (if the snapshot is reconnection-underway) optional Eden/System B support work.

**Valid tutorial spawn bases (intent):** Any **open Development Corporation foothold** present in the snapshot. For reconnection-underway class dumps, expect at least:

- **Luna** DC foothold(s) — default-safe tutorial; bulk industry and Earth-linked market legs
- **Mars** orbital and/or surface footholds once the core loop has opened them — denser trade-hub jobs
- **Venus** station / high-altitude footholds once extraction-era presence exists — gas/industrial flavor

Do not require every dump to offer every base. Tutorial gear and recipes are **local** to the chosen foothold. If only Luna is open, that is enough for first-player testing. Players are not offered a spawn at undeveloped bodies or at pure NPC logistics hubs with no foothold services.

The AI Manager and NPCs already run the economy. The tutorial teaches the player how to **plug in** (extract → process → craft/sell), not how to found Sol or control terraforming. Starter kit and available recipes depend on the foothold's local resources and what that snapshot has unlocked.

**Starter kit (intent):** minimal **basic harvest equipment** suited to the spawn body, plus access to **local processing** needed for the tutorial ladder. Not a free ship, shipyard, or full industrial suite. Haul capacity and owned transports are earned or bought after the basics, not granted at spawn.

### 5.4 UI / prototype views (intent for mock UIs)

Prototype and mock UIs should still reflect **current game intent**, even when data is fake:

- **Default player experience** to design for: spawn at an open **DC foothold**, tutorial **harvest → process → craft/sell**, markets and logistics already running under the AI Manager. Do not imply the player founds Sol, owns the shipyard, or drives planetary terraforming from the HUD.
- **Snapshot class**: views may target a specific dump (e.g. Luna-only, core-loop, **reconnection-underway**, or post-survey Eden). Label the mock state; do not present post-Snap / wormhole-admin screens as the only or default first login unless that snapshot is the chosen seed.
- **AI Manager**: remains background authority for NPC corps, orders, and gap-fill logistics. Player UI plugs into markets and contracts; it does not replace the Manager on arrival (see exploratory `PLAYER_HANDOFF` only if explicitly building a co-op/advisory mode).
- **Wormhole / EM / admin (Hammer, AWS, mass limits)**: valid for **network / admin / mid-late** prototypes. Keep them out of the default tutorial shell unless the mock is explicitly a reconnection or admin snapshot.
- **Money**: show **GCC** on foothold/corp contexts; **USD** on Earth-trade legs where relevant; do not invent unpaid mega terraforming budgets as the early market driver.

Canonical sequencing and money rules: this file. Doc priority when older AI Manager notes conflict: `docs/architecture/ai_manager/AGENT_READING_ORDER.md`.

---

## 6. What this document is not

- Not a substitute for detailed cycler/tug/shipyard implementation specs  
- Not locked Snap tonnage or EM corona rules  
- Not full player UX  
- Not a requirement that every test run use the same script  

When agents rank early AI Manager priorities, **prefer this spine over early terraforming buy spam or early EM-farm expansion.**

## Universe snapshots (DB dumps) for test and play

Long automated buildouts are expensive to re-run after every AI Manager change. **Database dumps (universe snapshots)** capture Sol/Eden (and related) state at chosen points so a run can start mid-spine.

**Purpose**
- Test AI Manager adaptations from a known state without simulating everything up to that point each time
- Support prescripted, free, and hybrid modes by *producing* dumps from long runs and *consuming* them in short tests
- Optionally seed playable servers (e.g. reconnection-underway as a candidate player-entry class dump)

**Example snapshot classes** (names illustrative, not locked filenames)
- Early Luna / pre-shipyard
- Shipyard online, pre-Mars–Venus expansion
- Core cycler loop + Mars hub forming
- Pre-Snap Eden at varying maturity
- Post-Snap Sol, pre-AWS reconnection
- Reconnection underway (Sol AWS, Eden sats/scouts/tug/WS move)
- Eden surveyed as Ghost / Remnant / Expanding

**Practice**
1. Run automated (NPC-only) buildout or load a prior dump
2. Export DB snapshot at the stage under test
3. After code changes, import that dump and observe AI Manager behavior
4. Promote useful dumps as named seeds for regression or play

Exact dump format, storage path, and tooling are implementation details. Intent: **snapshots are first-class** for AI Manager tuning and for optional player-start states.

## EM harvesting and network economy (later, not early Sol)

Exotic Matter (EM) from natural wormholes (and related AWS/stabilization infrastructure) is important for **interstellar links, portals, and high-end network ops**. It is **not** an early Sol priority.

- Preferred early ordering remains Luna → shipyard → core cyclers → Mars hub (see Core dependency chain above).
- EM harvest, containment, and stabilizing a natural throat with artificial counterbalance are **mid/late** systems after the core industrial spine exists.
- Natural links remain subject to mass limits, counterbalance, and Snap risk (storyline docs; thresholds in flux).
- Artificial management (AWS) improves stability; it does not remove EM cost or mass limits.
- Detailed harvest corona/surge rules and pricing are **open**; do not treat speculative frameworks as locked game facts.

Operational physics/topology intent: `docs/storyline/05_physics_topology.md`  
Snap / reconnection: `docs/storyline/02_crisis_mechanics.md`
