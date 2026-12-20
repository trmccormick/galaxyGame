> **Wiki section:** Player · **Status:** partial design-intent harvest — player hauling and provider direction are recorded; detailed contracts, provider behavior, and code alignment remain open

# Logistics and Hauling
> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-01  
> *Audit Summary:* Design intent specification. Code implementation pending or unverified as of audit baseline.

> **Cross-link:** For the authoritative pre-player-era logistics routing that gates all long-haul transit, see **[Station Construction Options](../engineering/station_construction_options.md)**. This page covers player-facing haul design; infrastructure routing is authority.

How material and cargo move between settlements, stations, and markets — and how that interacts with player and AI contracts.

**Related wiki pages**

- [Resource and market logistics](resource_and_market_logistics.md) — pricing, NPC bids/asks, warehouse caps  
- [Market and AI bootstrapping](market_and_ai_bootstrapping.md) — market bootstrap and AI use of markets  
- [Financial engine](financial_engine.md) — GCC/USD, fees, ledgers  
- [Atmospheric harvesting](../infrastructure/atmospheric_harvesting.md) — off-world gas/volatile sourcing costs  

**Deep reference (not this page):** `docs/architecture/` logistics / organizations / financial system docs; current source and tests for what is implemented *now*.

---

## Design intent

Galaxy Game treats logistics as a **first-class loop**, not background magic:

1. **Distance and capacity matter** — moving mass between bodies has cost, delay, and risk; local production competes with import.  
2. **Player agency on the route** — courier-style and contract-style work should be available to players; NPCs fill gaps when players do not.  
3. **Markets and warehouses couple to transport** — saturated storage and local production change whether hauling a load is worth it (see Resource and market logistics).  
4. **AI Manager is a participant** — autonomous construction and resupply should eventually post or take logistics demand through the same market/contract ideas, not a parallel invisible pipe (integration often still partial — check current source and tests).

Exact numbers (delta-v tables, hull types, insurance tiers) belong here or in linked pages only after they are confirmed against current code or explicitly listed as **options**.

---

## Open options (not locked)

Capture competing ideas here as the design flexes; do not bury them only in old task files.

| Topic | Option A (example) | Option B (example) | Notes |
|-------|--------------------|--------------------|--------|
| Who flies the route | Player courier contracts first; NPC fallback | Mostly automated fleet with player overrides | Align with organizations / contract docs when refreshed |
| Failure handling | Insurance + collateral | Simpler loss + reputation only | Financial Engine / org docs may describe one leaning |
| Portal / late-game FTL | See **[Portals & AWS](../technical/portals_and_aws.md)** for portal rules (mass limits, EM consumption, pairing constraints) and AWS inter-system networking. | — |
| Coupling to AI Manager | AI posts market/logistics demand | AI uses internal allocation only | Resource-and-Market page notes market integration gaps |

### ESTABLISHED INTENT — Autonomous cargo ships: navigation vs. commercial activity

There is a meaningful distinction between:
- **Autonomous navigation** — a ship's ability to travel between points without player input (pathfinding, fuel management, transit timing). This is a baseline capability all cargo ships have.
- **Configurable commercial activity** — whether that autonomous ship engages in commerce (buying/selling at waypoints, posting logistics contracts, seeking market opportunities) while en route. This is an optional behavior layer on top of navigation.

**Design implications:**
- A ship can be autonomous but commercially passive (deliver cargo only to its destination).
- A ship can be autonomous and commercially active (seek best prices at intermediate stops, post buy/sell orders along its route).
- The AI Manager could configure commercial activity levels per fleet: "deliver only" vs. "maximize revenue en route."
- Players might charter autonomous ships with configurable commercial settings.

**Undecided implementation details:**
- Should commercial activity be a ship property or a mission/contract property?
- Can a player override an autonomous ship's commercial decisions mid-transit?
- Does commercially active navigation create balance issues (e.g., AI out-trading players)?

Update this table when harvest or compare passes settle a choice; mark the current leaning in one sentence under the table.

---

### DIRECTION — Logistics providers and player hauling contracts

A logistics provider is the operational service through which an organization offers transport capability. The organization and its provider capability are related but distinct: an organization owns accounts and assets, while its provider profile describes the transport methods and service characteristics it can offer.

The legacy logistics-provider design describes a possible player-facing economy in which:
- NPC and player logistics providers can offer cargo transport services.
- A player can inspect available courier/hauling work and the provider rates associated with it.
- Players can compete for cargo work by offering a better rate or service.
- Provider capabilities and reliability help distinguish services; price is also relevant.
- Players earn GCC by carrying out logistics work, while NPC providers continue to cover routes and demand not served by players.

This is a **DIRECTION**, not a finalized contract-market specification. The older provider-selection sketch prioritizes capability match, then reliability, with price as a tie-breaker. Route suitability, current workload, availability, and exact price formation remain OPEN. The legacy seeded-provider names, fee values, reliability ratings, and infrastructure-phase price tables are not adopted as current gameplay values.

**Open details:**
- Which provider capabilities and transport methods are visible to players.
- How player-owned craft, organizations, and provider records relate.
- Whether player bids compete directly with NPC provider rates or use a separate contract process.
- How availability, route fit, reliability, price, and delivery performance affect selection.
- Whether insurance, collateral, reputation, or other failure-handling rules are needed.
- How commercial activity during autonomous transit relates to a ship's mission or contract.

## What this page is not

- **Not** the financial tax/fee schedule (that content was incorrectly stored under this filename; fee/peg material belongs under [Financial engine](financial_engine.md) and [Resource and market logistics](resource_and_market_logistics.md)).  
- **Not** a full API or class listing — link to architecture when a service is confirmed canonical.  
- **Not** portal design — later-game transport gets its own subsection or child page when ready.

---

## StarSim Zero-Cheat Enforcement

All material and cargo described in this page is subject to the same physical constraints as every other Galaxy Game system. Nothing appears without a supply chain.

**Zero-cheat rules for logistics:**

1. **No spawned market supply.** NPC buy/sell orders, player haul capacity, and AI resupply deliveries are backed only by physically extractable resources — mining output, atmospheric processors, refineries, or confirmed transit arrivals at settlement warehouses. Refined metals, fuels, station modules, and all other commodities must pass through production pipelines before entering any market layer.

2. **Mass conversion ratios are binding.** All material conversions between resource types use immutable mass-to-mass (or mass-to-slag) ratios defined in game constants. No service may shortcut these to produce more output than the input physically allows.

3. **Transit vectors carry supply.** Market stockpiles at any settlement increase only when a physical haul vector delivers cargo — via player courier, NPC freight run, or automated logistics chain confirmed against delta-v constraints and fuel availability from the relevant HLT class routing table (inner-system MK1 loops vs outer-system MK2/MK3 cycler transit through the Mars hub).

4. **Station stockpiles are physical.** Station/module inventories cannot be "spawned" into existence or inflated beyond their construction mass budget. Every unit on a station's shelves represents extracted material, refined input from upstream facilities, or transit-arrived cargo from another body via the logistics pipeline.

---

## StarSim Cold-Storage Alignment for Transit Vectors

All cargo status and active haul vectors conform to the StarSim Instantiation Protocol:

**In-horizon (active):** When a transport vehicle is within an active player sensor horizon it receives full physics ticks — delta-v consumption, fuel burn, transit progress, and cargo state update in real time. Market delivery on arrival triggers immediate inventory updates at the destination settlement.

**Out-of-horizon (cold storage):** When a transport or haul vector leaves all active sensor horizons its full state (position, velocity, heading, cargo manifest, remaining distance, fuel reserves, HLT class) serializes into lightweight JSON on disk cold storage and is invalidated from RAM. When the entity re-enters any sensor horizon:

1. The engine loads the JSON state from disk.
2. Transit progress is computed deterministically using `timestamp_delta × configured_velocity` with fuel depletion proportional to elapsed time and HLT class specifications.
3. The entity is re-instantiated as a live physics object in the simulation.
4. If transit was complete during cold storage, cargo is delivered immediately upon re-instantiation without requiring the vehicle to re-travel the route.

**No shortcut bypasses cold storage:** No mechanism exists for market supply or stockpiles to appear at a destination "as if" transit completed without first serializing the haul vector, computing deterministic delta progress, and committing cargo on verified arrival. Every unit delivered corresponds to a physical extraction event upstream combined with a deterministically computed transit vector through the logistics pipeline.

---

## Next compare / harvest steps

1. Confirm which transport/contract services exist in code today (names and behavior).  
2. Pull durable intent from logistics-related task files into **Open options** and a short “Current leaning” note.  
3. Add player-facing “how a haul works” once the live loop is stable enough to describe without lying.
