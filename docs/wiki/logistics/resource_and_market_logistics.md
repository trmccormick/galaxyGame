> **Wiki section:** Logistics · **Status:** legacy implementation notes — reconcile against the canonical market specification

# Resource & Market Logistics — Technical Specification
> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-01  
> *Audit Summary:* Design intent specification. Code implementation pending or unverified as of audit baseline.

> **STATUS: SUPPORTING / LEGACY MARKET NOTES**
> The canonical authority for current market, EAP, autonomous NPC market, and price-discovery intent is [Markets, EAP, and GCC/USD Peg](../markets/markets_eap_and_peg.md). This page retains older implementation notes and code-review findings; where its pricing assumptions conflict with the canonical page, the canonical page governs. Verify runtime flags against implementation before code changes.

> **Cross-link:** For the authoritative pre-player-era logistics routing (Mars cycler hub network, MK1/MK2/MK3 HLT gating, Venus-Luna chemical loop), see **[Station Construction Options](../engineering/station_construction_options.md)**. This page covers player-facing market pricing only.

**Related:** For the AI Manager economic behavior that consumes these markets (debt/austerity modes, Virtual Ledger clearing, stockpile targets, NPC buy/sell bands), see **[AI Manager Economic Loops](./ai_manager_economic_loops.md)**.

> **How to use this template:** This page defines the canonical rules for how resources are priced, traded, and managed across Galaxy Game's market layer. It serves two audiences simultaneously: player-facing documentation explaining how market mechanics work, and developer-facing specification governing how `Market::NpcPriceCalculator`, `Market::TradeExecutionService`, and related services must behave.
>
> **Verify-against-source flags:** Sections marked `[VERIFY AGAINST SOURCE]` contain mechanics specified from design intent but not yet confirmed against the `NpcPriceCalculator` source file. These must be validated during next week's testing phase before this page is treated as fully authoritative.
>
> **Authoritative constants:** All numeric thresholds reference `config/initializers/game_constants.rb`. If a discrepancy exists between this page and the initializer, the initializer is authoritative.

---

## 1. Currency & Pricing Foundation

### The GCC / USD Bootstrap Peg

Galaxy Game operates with two currency systems during the bootstrap phase:

**USD (United States Dollars):** In the initial Sol/Luna bootstrap economy, USD is the Earth-side reference currency for Earth-origin imports, Earth-side corporate contracts, import invoices, and transportation costs; exchange/settlement is routed through the Luna/L1 interface. This describes the initial operating arrangement, not a permanent architectural restriction on USD circulation or on the use of other Earth currencies (such as EUR/GBP) in later economic networks. Terrestrial entities do not use GCC in the initial arrangement; GCC's LDC issuance and circulation policy is specific to the space-side bootstrap.

**GCC (Galactic Crypto Currency):** The off-world ledger-native digital settlement currency. USDC-like at birth — 1:1 USD-referenced for bootstrap calibration so common material and blueprint data can embed present-day real-world values without fantasy pricing scales. All player accounts, colony budgets, courier contracts, and market orders are denominated in GCC.

**The Bootstrap Peg (Calibration Mechanism):**

```
GCC_TO_USD_INITIAL = 1.0
1 USD = 1 GCC  (bootstrap phase)
```

The peg is a **calibration mechanism**: it anchors GCC to present-day real-world pricing during bootstrap so that blueprints, material costs, and Earth-sourced data remain grounded without requiring fantasy economic scaling. No service may hardcode a numeric conversion rate — all references must use this constant or its designated successor.

**Legacy EAP note:** This page retains earlier EAP wording for historical context. The current canonical definition and policy are in [Markets, EAP, and GCC/USD Peg](../markets/markets_eap_and_peg.md). Formula:

```
EAP = Earth USD reference cost (+ refining factor where applicable) + transport cost to destination settlement
```

While the bootstrap peg holds, EAP is quoted 1:1 in GCC per settlement. For historical context and prior derivation, see `docs/wiki_reorganization/economy/03-market-and-pricing.md §2` (legacy source reference).

**Decoupling:** `[TARGET DESIGN INTENT ONLY]` The fixed peg is dropped when the off-world economy matures — specifically when GCC-side volume and trade value rival the USD/Earth channel. After unpeg, USD and GCC floating rates diverge and seeded blueprint prices drift with play rather than remaining frozen to the Earth catalog. Until that threshold is met: `[PENDING]` do not treat GCC as a floating currency in any current service logic.

---

## 2. NPC Price Calculator

### Overview

`Market::NpcPriceCalculator` is the central price oracle for all NPC-side market interactions. It provides two price directions:

| Method | Direction | Used By |
|---|---|---|
| `.calculate_ask(settlement, resource, supply:)` | NPC selling to player | `Market::Marketplace.get_price`, `Market::Order#price_per_unit` (sell orders) |
| `.calculate_bid(settlement, resource, demand:)` | NPC buying from player | `Market::Marketplace#find_matching_orders`, `Market::Order#price_per_unit` (buy orders) |

Both methods take the settlement as context because pricing is settlement-relative — a resource's value depends on local supply scarcity, production capacity, and import dependency at the specific colony.

### Base Pricing Rules

**Rule 0 — Markets Are Regional.** Price and inventory information is local to each settlement's marketplace. Information about prices, demand, or inventory in other systems becomes stale while traveling — there is no real-time cross-system price feed. Persistent demand (such as nitrogen on a world without local production) does not guarantee a particular price or purchasing capacity when a shipment arrives; the destination market may have absorbed that demand by the time cargo gets there, or may lack the warehouse capacity or GCC liquidity to buy at the expected rate.

**Rule 1 — Earth import reference.** For any resource that has no local production source at the settlement, compare local supply with the current delivered Earth alternative: Earth spot estimate + current route-specific transport cost. The 1320.00 USD/kg constant is a legacy bootstrap reference, not a universal ceiling. Whether the AI Manager's intended EAP rejection ceiling is enforced by the current runtime path remains a separate verification item.

**Rule 2 — Local Production Override.** When a settlement has active local production facilities for a resource, the calculator switches from Earth import pricing to a locally-derived cost model. The local cost is computed from facility operational costs, energy consumption, and throughput capacity — not from the Earth import baseline. `[VERIFY AGAINST SOURCE — confirm local facility detection logic and cost model]`

Example: A settlement with an active `water_mining` facility will have water priced based on local extraction costs, not Earth import rates. The calculator detects the presence of `water_mining` (or equivalent facility type) and routes to local pricing. `[VERIFY AGAINST SOURCE — confirm `water_mining` as the facility key used in the check]`

**Rule 3 — Scarcity Premium.** `[TARGET DESIGN INTENT ONLY]` When local supply is critically low, the NPC ask price scales upward from the base cost. Conversely, the NPC bid price scales downward when supply is abundant. The scarcity/abundance scaling is applied by the calculator before the warehouse cap check. `[VERIFY AGAINST SOURCE — confirm scarcity scaling exists and document the formula]` Formula variables (e.g., `scarcity_multiplier`, `demand_elasticity`) described in this section are design intent only — they represent the target dynamic pricing model, not verified runtime calculations.

### Pricing Formula Structure

`[VERIFY AGAINST SOURCE — fill in from NpcPriceCalculator source once available]`

The expected structure based on design intent:

```
calculate_ask(settlement, resource, supply:)
  1. Check for local production facility → use local cost model if present
  2. Fall back to current delivered Earth alternative (Earth spot estimate + route/cargo-specific transport cost)
  3. Apply scarcity premium if supply is critically low
  4. Return final ask price in GCC

calculate_bid(settlement, resource, demand:)
  1. Check for local production facility → use local cost model if present
  2. Apply abundance discount if settlement supply is high
  3. Apply warehouse excess check → no NPC buy bid when settlement inventory is above the 0.70 threshold
  4. Return final bid price in GCC, or 0 if NPC refuses to buy
```

---

## 3. Warehouse Constraints & the 0.70 Inventory Excess Threshold

### The NPC Refusal Threshold

NPC buy bids are suppressed when the settlement's inventory level exceeds the configured threshold, which defaults to **0.70 (70% of warehouse capacity)**.

```
EconomicConfig.npc('inventory_high_threshold') || 0.70
```

When the inventory level is above the configured `inventory_high_threshold` (default 0.70), `NpcPriceCalculator` suppresses the NPC buy bid (returns `nil` in the inspected implementation). Without a positive NPC bid, the player sell order does not match.

**Verified against current code:** `inventory_high_threshold` defaults to 0.70 through `EconomicConfig`; the calculator's inventory-excess check uses `level > threshold` and the bid path returns `nil` when excess inventory is detected.

**Gameplay implication:** Players attempting to sell into a saturated market receive no NPC buy offer. The order is placed but finds no match and remains open until it expires (24 hours after creation, per `Market::Order#expires_at`). Players should monitor settlement inventory levels before committing large sell orders.

**AI Manager implication:** The `AutonomousConstructionManager` must check warehouse capacity before posting resource procurement orders through the market. Procurement orders for resources already above the 0.70 inventory-excess threshold will silently fail to match. `[PENDING — AI Manager ↔ Market integration not yet implemented; this check must be added when that integration is built]`

### Warehouse Capacity Reference

`[VERIFY AGAINST SOURCE — document the warehouse capacity model and which model/service owns it]`

Warehouse capacity is settlement-relative and resource-type-relative. Known related constants from `GameConstants`:

```ruby
STORAGE_WORKERS_RATIO = 0.1       # 10% of population allocated to storage
STORAGE_CAPACITY_PER_WORKER = 1000 # kg per storage worker
```

Effective storage capacity for a settlement with population N:
```
storage_workers = N * STORAGE_WORKERS_RATIO
max_capacity_kg = storage_workers * STORAGE_CAPACITY_PER_WORKER
npc_refuses_to_buy_at = configured_inventory_threshold # default 0.70
```

Example — 1,000-person colony:
- Storage workers: 100
- Max capacity: 100,000 kg
- NPC refusal threshold: 80,000 kg of any single resource

---

## 4. Local Manufacturing Override

### When Local Production Replaces Earth Import Pricing

The `NpcPriceCalculator` checks for the presence of active local production facilities before falling back to Earth import pricing. If a qualifying facility is detected at the settlement, the locally-derived cost model is used instead of `INITIAL_TRANSPORTATION_COST_PER_KG`.

`[VERIFY AGAINST SOURCE — confirm the full list of facility types and their resource mappings]`

**Known facility-to-resource mappings (design intent — verify against source):**

| Facility Type | Resource Produced | Pricing Switch |
|---|---|---|
| `water_mining` | Water / LOX (electrolytic) | Local extraction cost replaces Earth import ceiling |
| `atmospheric_processor` | O2, N2 (separated) | Local processing cost replaces Earth import ceiling |
| `solar_array` / `reactor` | Energy | Local generation cost replaces Earth import ceiling |
| `regolith_processor` | Construction materials | Local processing cost replaces Earth import ceiling |

**Override logic:** If the settlement has an active facility of the matching type, the calculator computes:
```
local_cost = facility.operational_cost_per_unit + facility.energy_cost_per_unit
```
And prices from this local cost rather than the Earth import ceiling. `[VERIFY AGAINST SOURCE — confirm cost model fields]`

### Implication for the Bootstrap Phase

During the Sol system bootstrap (Luna Pattern), the L1 orbital depot and moon-based facilities are the first local production sources. Until those facilities are online, all resources price at the Earth import ceiling. The economic incentive to build local production is therefore strongest in Phase 1 and decreases as local capacity grows — this is the intended pressure that drives the settlement progression arc.

---

## 5. Order Lifecycle Reference

*For full detail see `logistics/market_and_ai_bootstrapping.md`. This section summarises the lifecycle rules relevant to resource logistics planning.*

### Order Types

| Enum Value | Integer | Description |
|---|---|---|
| `buy` | 0 | Player or AI purchasing resource from NPC |
| `sell` | 1 | Player or AI selling resource to NPC |

**Current matching status:**
- Sell orders: NPC synthetic buy order generated via `calculate_bid`. Active and working (enum mismatch bug is known — see Bootstrapping page gap #1). 
- Buy orders: NPC sell matching not yet implemented. Returns empty array. `[PENDING]`

### Order Expiry

All orders expire 24 hours after creation (`Market::Order#expires_at = created_at + 24.hours`). Expired orders have status `'expired'` and are not matched. There is no automatic cleanup job documented yet — `[VERIFY AGAINST SOURCE — confirm whether an expiry sweep job exists]`.

### Key Pricing Rules Summary

| Condition | NPC Bid Result | NPC Ask Result |
|---|---|---|
| Settlement has local production facility | Local cost model | Local cost model |
| No local facility; Earth import required | Earth import ceiling (1320.00 GCC/kg at peg) | Earth import ceiling |
| Settlement inventory > 70% configured threshold | No NPC buy bid | Normal (NPC still sells) |
| NPC bid returns 0 or nil | No match; order unfilled | N/A |
| NPC bid returns positive; volume > 0 | Synthetic NPC order created | N/A |

---

## 6. Resource Categories

*Document each resource category active in the current simulation. Add rows as new resource types are introduced.*

---

## ESTABLISHED INTENT — Player economic roles

Players can operate businesses that support other settlements, not just their own. The four primary economic roles are:

| Role | Description | Example |
|------|-------------|---------|
| **Harvesting** | Extract raw materials from celestial bodies (mining, atmospheric skimming, ice drilling) | Luna regolith mining; Venus CO₂ skimming |
| **Manufacturing** | Process raw materials into usable products (refining, ISRU, fabrication) | Methalox production from lunar H₂ + Venusian CO₂ |
| **Trading** | Buy low, sell high across settlements; exploit price arbitrage between bodies | Buy LOX at Luna, sell at Mars during shortage |
| **Logistics** | Operate transport routes between settlements; courier contracts, cycler operations | Run regular Luna→L1 fuel delivery route |

**Design implications:**
- A player can specialize in one role or operate multiple businesses simultaneously.
- Player businesses can support other settlements (e.g., a harvesting business that supplies LOX to Mars without owning a Mars settlement).
- This creates natural interdependence between settlements and players who don't own them.
- NPC AI Manager fills gaps when no player operates in a given role or location.

**Undecided implementation details:**
- Are there licensing or certification requirements for each role?
- Can players subcontract to other players, or is it always direct settlement-to-settlement?
- Does the UI present these as distinct "business types" or just as market activities?

`[FILL IN FROM GAME DATA — resource list not confirmed from source files reviewed to date]`

| Resource | Category | Primary Source | Earth Import Eligible | Local Production Facility |
|---|---|---|---|---|
| LOX (Liquid Oxygen) | Life support | Atmospheric electrolysis / Earth import | Yes | `atmospheric_processor` |
| Water | Life support | Water mining / Earth import | Yes | `water_mining` |
| Nitrogen (N2) | Atmospheric | Mars cycler hub routing / Earth import | Yes | `atmospheric_processor` |
| Venusian Nitrogen | Atmospheric (premium) | Venusian-analog harvesting | No | N/A |
| Lunar Titanium | Construction | Lunar regolith processing | No | `regolith_processor` |
| Energy | Utilities | Solar / Reactor | No | `solar_array` / `reactor` |

---

## 7. Logistics & Transport Economics

### HLT Class Routing Restrictions

Heavy Lift Transport (HLT) classes are **gated by operational range** to prevent inner-system craft from undertaking deep-space runs they cannot support:

* **MK1 HLT — Inner-System Only:** Restricted to Earth ↔ Luna ↔ Venus loops (LEO, L1 depots, PSR ice routes). MK1 vessels lack the shielding, life-support endurance, and structural rating for long-range transit.
* **MK2 / MK3 Cyclers — Outer-System Gated:** All runs beyond the inner-system triangle (Mars moons, Belt anchor positions, no-moon asteroid repositioning) require MK2 or MK3 class cyclers built at L1 shipyards per the pre-player pipeline. These long-range transports carry redundant power. **Cycler propulsion is not settled** (`OPEN`): the intent (owner, 2026-11-02; designs are early) is that a cycler accepts several compatible engine types, possibly more than one type on a single craft. Slag propellant, made from hollowing small moons and asteroids, is the main propellant of the **Tug** craft, not a defined cycler engine. The Fusion Torch Drive is a later-tech-tree propulsion design and is not part of the current cycler design.
* **No direct Titan-to-Luna or Titan-to-Earth transport:** All off-world logistics routes transit through the **Mars cycler hub network** (Phobos/Deimos relay stations). Direct deep-space hauls bypassing the Mars hub are not permitted under current infrastructure rules. `[VERIFY — confirm Mars-hub routing enforcement in market service logic]`

### Earth Import Cost Model — dynamic route cost

The legacy `INITIAL_TRANSPORTATION_COST_PER_KG = 1320.00 USD/kg` value is a bootstrap-era reference, not a fixed transport charge for every Earth-origin resource or destination. The initial 1:1 USD/GCC peg makes the numeric values equivalent at bootstrap, but it does not make the transport rate permanent.

Use the current route- and cargo-specific transport cost when calculating delivered Earth imports and destination EAP. Relevant factors include cargo category/mass, route distance and gravity-well costs, provider rates, route modifiers, and operational logistics infrastructure such as launch staging, depots, refueling, propellant supply, shipyards, transports, and cycler/freight capacity.

As the AI Manager builds and operates the logistics network, the effective cost per unit should generally fall on routes that benefit from the new capacity and infrastructure. Do not apply a discount merely because infrastructure is planned; it must be operational, supplied, connected, and have capacity. Include capital, maintenance, fuel, and operating costs in the appropriate cost model rather than treating transport as free.

Transport costs therefore change over time and by route. Recalculate current quotes/EAP when route conditions change, while preserving completed transaction prices as historical records. Local/off-world sourcing should be compared with the current delivered alternative, not a permanent 1,320 GCC/kg threshold.

### Off-World Harvesting Economics

*(See [docs/wiki/infrastructure/atmospheric_harvesting.md](../infrastructure/atmospheric_harvesting.md) for full detail on harvesting economics by source type.)*

| Source | Effective Cost Range | Notes |
|---|---|---|
| Mars-cycler-hub N2 (established pipeline) | ~400–800 GCC/kg | Distance-dependent; amortises over transit cycles through the hub network |
| Asteroid volatile haul | ~200–600 GCC/kg | High variance; dependent on delta-v and belt proximity |
| Local electrolytic O2 (from water ice) | ~50–150 GCC/kg equivalent | Best long-term O2 source; power-limited |
| Venusian-analog processed N2 | ~2,640–3,960 GCC/kg | Only viable as CO2 harvest; N2 is byproduct |

## Cislunar depot roles (DIRECTION)

Early Sol uses distinct depot roles so fuel and cargo prices follow gravity, not a single global ticker.

### LEO depots
- Earth launch staging and crew/high-tech cargo interface.
- Outbound craft top up propellant here instead of lifting full loads from the surface.
- Returning craft can sell **excess fuel already in LEO** into the depot rather than hauling it down the well.
- LEO fuel price is capped by Earth surface fuel cost + surface-to-LEO launch cost. Space-sourced fuel (Luna, L1, skimmers) undercuts that ceiling.

### Earth–Moon L1 depot
- Cislunar gateway and deep-space staging.
- Primary interchange for Lunar volatiles/fuel into the wider network.
- Preferred top-up point for long-haul craft that should not drop deep into Earth's well.
- Fueled mainly from Luna / near-Earth sources; departure toward Mars/Belt from L1 is much cheaper in delta-v than from LEO or surface.

### Pricing implication
- **Earth-dependent goods** (high-tech, machinery): EAP rises with distance from Earth (surface → LEO → L1 → outer).
- **Space-native goods** (fuel, bulk volatiles, local metals): priced from local extraction + short-haul freight; Earth launch parity is a ceiling at LEO, not a floor on Luna/L1.

NPC seed orders at early hubs still use the **80 % buy / 90 % sell of local EAP** band documented on the AI Manager economic loops page. Pre-player NPC haulers between Luna, L1, and LEO exist to mature order books and price history before players arrive.

---

## 8. AI Manager Market Integration — Current Status

The `AutonomousConstructionManager` does not currently interact with `Market::Marketplace`, `Market::Condition`, or `Market::Order`. The `Market::Condition` model contains an explicit TODO for this integration.

**Intended integration path (not yet implemented):**

1. AI Manager assesses resource shortfall for a construction phase.
2. AI Manager checks settlement warehouse inventory against the configured inventory-excess threshold (default 0.70) before posting.
3. AI Manager posts a buy order via `Market::Marketplace#place_order` for the shortfall quantity.
4. NPC sell matching (currently unimplemented) fulfils the order.
5. AI Manager confirms resource receipt and proceeds with construction phase.

Until step 4 is implemented, AI Manager procurement operates outside the market system. This is the highest-priority market integration gap for Phase 4.

---

## 10. StarSim Zero-Cheat Enforcement

- [x] **NPC inventory threshold verified:** `NpcPriceCalculator` uses `EconomicConfig.npc('inventory_high_threshold') || 0.70`; the bid path suppresses buying when inventory is above that threshold. Other pricing and local-facility details in this legacy page remain subject to the specific VERIFY markers below.
- [ ] **Buy-side NPC matching not implemented:** `Market::Marketplace#find_matching_orders` returns `[]` for all buy orders. NPC sell-to-player matching is a confirmed open gap.
- [ ] **NPC buy capacity hardcoded at 1000:** `npc_capacity = 1000` in `find_matching_orders`. Must be driven by settlement state or a configurable market parameter.
- [ ] **Order expiry sweep job not confirmed:** Orders expire after 24 hours but no cleanup job has been identified. Expired orders may accumulate in `market_orders` table.
- [ ] **AI Manager ↔ Market integration missing:** `AutonomousConstructionManager` does not post orders through the market. Pre-player bootstrapping cannot respond to live price signals until this integration is built.
- [ ] **`supply` and `demand` columns on `Market::Condition` not confirmed:** Referenced in a code comment but not verified as actual database columns.
- [ ] **GCC decoupling mechanism not implemented:** No volume threshold or decoupling trigger has been found in source. The 1:1 peg is permanent until this is built.
- [ ] **Resource category list incomplete:** The resource table in Section 6 is based on game design intent, not an extracted resource registry. Verify and expand against actual game data.

---

## 10. StarSim Zero-Cheat Enforcement

Market supply curves **cannot be fabricated, spawned, or abstracted** — every NPC bid/ask and every player sellable quantity must be traceable to a physical production or extraction source within the simulation. This rule prevents economy-breaking exploits where materials appear without corresponding mass flow through the game's logistics systems.

**Enforcement rules:**

1. **No market supply from nothing:** NPC buy offers, player sell orders, and wholesale trades are backed only by physically extractable resources — mining output, atmospheric processors, electrolytic plants, refineries, or verified transit arrivals at a settlement warehouse. Refined metals, fuels, and station modules must always pass through physical production pipelines before entering the market layer.

2. **Mass conversion ratios are binding:** All material conversions between resource types use immutable mass-to-slag (or mass-to-mass) ratios defined in `config/initializers/game_constants.rb` or equivalent source. No service may shortcut these ratios to produce more output than the input physically allows.

3. **Transit vectors carry supply:** Market stockpiles at any settlement increase only when a physical haul vector delivers cargo to that location — via player courier, NPC freight run, or automated logistics chain confirmed against delta-v constraints and fuel availability from the relevant HLT class routing table (inner-system MK1 loops vs outer-system MK2/MK3 cycler transit through the Mars hub).

4. **Station stockpiles are physical:** Station/module inventories cannot be "spawned" into existence or inflated beyond their construction mass budget. Every unit on a station's shelves represents either raw material extracted during that session, refined input from an upstream facility, or transit-arrived cargo from another body via the established logistics pipeline.

> **Cross-link:** Infrastructure routing and HLT class restrictions for supply delivery are defined in **[Station Construction Options](../engineering/station_construction_options.md)**. All off-world commodity flow transits through the Mars cycler hub network — no direct Titan-to-Luna or Titan-to-Earth transport exists.

---

## 11. StarSim Cold-Storage Alignment

All cargo status and active haul vectors conform to the **StarSim Instantiation Protocol** so that unmonitored logistics do not consume simulation memory while remaining deterministically computable.

### Active Transit (In-Horizon)

When a transport vehicle, cycler, or freight vessel is within an active player sensor horizon:

- The entity receives full physics ticks each cycle — delta-v consumption, fuel burn, transit progress, and cargo state are updated in real time.
- Its position, velocity, and manifest are held in RAM as live simulation objects.
- Any market delivery completion triggers immediate inventory updates at the destination settlement.

### Cold Storage (Out-of-Horizon)

When a transport vehicle or active haul vector leaves all active sensor horizons — for example, a cycler on a long-range outer-system route past the Mars hub relay:

1. **Serialize to JSON:** The entity's full state (position, velocity, heading, cargo manifest, remaining transit distance, fuel reserves, HLT class configuration) is serialized into a lightweight JSON file written to disk cold storage.
2. **Invalidate from RAM:** The live simulation object is removed from memory; it no longer ticks each cycle.
3. **Deterministic delta update on re-entry:** When the transport enters any sensor horizon again (triggered by proximity sweep, cycler approach vector, or manual waypoint check), the engine:
   - Loads the JSON state from disk cold storage
   - Computes transit progress deterministically using `timestamp_delta × configured_velocity` with fuel depletion proportional to elapsed time and HLT class specifications
   - Re-instantiates the entity as a live physics object in the simulation
4. **Cargo delivery:** If transit was complete during cold storage (i.e., the timestamp delta exceeds remaining transit distance), cargo is delivered immediately upon re-instantiation — settlement inventory is updated without requiring the vehicle to re-travel the route.

**No shortcut bypasses cold storage:** There is no mechanism for market supply or stockpiles to appear at a destination "as if" transit completed without first serializing the haul vector, computing deterministic delta progress, and committing cargo on verified arrival. Every unit delivered corresponds to a physical extraction event upstream combined with a deterministically computed transit vector through the logistics pipeline.

---

## 12. Revision History

| Date | Author | Change Summary |
|---|---|---|
| [Date] | [Author] | Initial template — Phase 3 documentation sprint |
| [Date] | [Author] | [Description] |

---

*Last verified against: `app/models/market/marketplace.rb`, `app/models/market/condition.rb`, `app/models/market/order.rb`, `config/initializers/game_constants.rb` — Phase 3 (Integration & Restoration). Sections marked `[VERIFY AGAINST SOURCE]` require `NpcPriceCalculator` source review.*
