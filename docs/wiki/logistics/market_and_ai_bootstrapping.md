> **Wiki section:** Player (markets) / Technical (class map) · **Status:** implementation-oriented; re-verify paths and PENDING items against current tree

# Market Architecture & AI Manager Bootstrapping
> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-01  
> *Audit Summary:* Design intent specification. Code implementation pending or unverified as of audit baseline.

> **STATUS: SUPPORTING MARKET IMPLEMENTATION NOTES**
> The canonical authority for market pricing, EAP, autonomous NPC market formation, and price discovery is [Markets, EAP, and GCC/USD Peg](../markets/markets_eap_and_peg.md). This page retains older implementation details and lifecycle notes; reconcile any conflicting pricing assumptions against that canonical specification. Verify runtime flags against implementation before code changes.

> **SCOPE:** Supporting implementation notes and historical lifecycle mapping. The current canonical market intent is in `markets_eap_and_peg.md`; class names, method signatures, field names, and runtime behavior on this page must be re-verified against current code. Fields or models not confirmed in source remain `[PENDING]`.

**Cross-link:** For the authoritative pre-player-era logistics routing (Mars cycler hub network, MK1/MK2/MK3 HLT gating, Venus-Luna chemical loop), see **[Station Construction Options](../engineering/station_construction_options.md)**. This page covers market bootstrapping and player-facing pricing only.

**Related:** For how the AI Manager actually lives with these numbers (debt-driven austerity, Virtual Ledger clearing, NPC buy/sell bands, stockpile buffer targets), see **[AI Manager Economic Loops](./ai_manager_economic_loops.md)**.

---

## 1. Component Map

| Role | Class | Path |
|---|---|---|
| Market entry point | `Market::Marketplace` | `app/models/market/marketplace.rb` |
| Per-resource market state | `Market::Condition` | `app/models/market/condition.rb` |
| Individual trade orders | `Market::Order` | `app/models/market/order.rb` |
| Price history records | `Market::PriceHistory` | `app/models/market/price_history.rb` |
| NPC price calculation | `Market::NpcPriceCalculator` | `app/services/market/npc_price_calculator.rb` |
| Trade execution | `Market::TradeExecutionService` | `app/services/market/trade_execution_service.rb` |
| Supply chain | `Market::SupplyChain` | `app/models/market/supply_chain.rb` |
| Pre-player construction | `AutonomousConstructionManager` | `lib/ai_manager/autonomous_construction_manager.rb` |
| Settlement anchor | `Settlement::BaseSettlement` | `app/models/settlement/base_settlement.rb` |

---

## 2. Macro-Economic Framework & Currency Peg

The Sol system bootstrap phase enforces a strict financial boundary between Earth-side and off-world markets, grounded in `game_constants.rb`:

**Earth entities do not trade in GCC.** Terrestrial corporations operating on Earth are compensated in USD. USD is used to finance Earth-side imports. The legacy `INITIAL_TRANSPORTATION_COST_PER_KG = 1320.00 USD/kg` value is a bootstrap reference, not a fixed rate for all cargo or routes. Delivered cost must use current route- and cargo-specific transport pricing; see [Markets, EAP, and GCC/USD Peg](../markets/markets_eap_and_peg.md).

**The GCC bootstrap peg** is enforced by `GCC_TO_USD_INITIAL = 1.0` — a direct 1:1 stable parity coupling:

```
1 USD = 1 GCC  (bootstrap phase only)
```

This fixed rate holds until lunar and off-world market infrastructure scales to a target volume threshold, at which point GCC decouples from USD and floats on open market exchanges. The decoupling mechanism and volume threshold are `[PENDING — not yet implemented in source]` **TARGET DESIGN INTENT**: The decoupling volume trigger and floating exchange rate mechanics described here represent the target design state; no runtime code currently enforces or computes this behavior.

---

## 3. Market Model Architecture

### 3.1 `Market::Marketplace`

**Table:** `market_marketplaces`

The marketplace is the top-level market entity. Each marketplace belongs to exactly one settlement and serves as the orchestration layer for order placement, NPC matching, and trade execution.

**Associations:**

| Association | Type | Details |
|---|---|---|
| `settlement` | `belongs_to` | `Settlement::BaseSettlement` |
| `market_conditions` | `has_many` | `Market::Condition`, FK: `market_marketplace_id` |
| `prices` | `has_many through` | Through `:market_conditions` |
| `orders` | `has_many through` | Through `:market_conditions`, source: `:orders` |

**Key methods:**

`self.get_price(item, seller:, demand: 1)` — Class method. Resolves the seller's settlement (handling three possible seller interfaces: `.settlement`, `.base_settlement`, or the seller object itself), extracts a resource name string, and delegates to `Market::NpcPriceCalculator.calculate_ask`. Returns `0.0` if the calculator returns nil.

`place_order(params)` — Places and immediately attempts to match an order. Runs inside a transaction. The full internal chain is:

```
place_order(params)
  → prepare_order_params      # strips :price, renames :volume to :quantity,
                              # resolves Market::Condition via find_or_create_by!
  → create_order              # creates Market::Order via condition.market_orders.create!
  → match_orders              # calls find_matching_orders, then execute_trades if matches found
  → finalize_order_return     # reloads order; returns nil if quantity == 0, order otherwise
```

**Important:** `:price` is stripped from the params hash inside `prepare_order_params`. Callers must not set price — it is determined entirely by `Market::NpcPriceCalculator` at execution time.

**Important:** The `:volume` key is renamed to `:quantity` internally. Callers may pass either key; the model normalises to `:quantity`.

`find_matching_orders(new_order)` — For sell orders (detected via the enum predicate `sell?`), queries `Market::NpcPriceCalculator.calculate_bid` to get the NPC buy price, caps trade volume at `min(order.quantity, 1000)` (NPC buy capacity is currently hardcoded at 1000 — flagged as a TODO to make dynamic), and returns a synthetic NPC buy order as an `OpenStruct` if both volume and price are positive. Returns an empty array for buy orders — **buy-side matching is not yet implemented**.

`execute_trades(sell_order, matching_orders)` — Delegates all execution to `Market::TradeExecutionService.execute!(sell_order, trade_volume, trade_price, settlement)`. Trade volume is `min(sell_order.quantity, npc_order.quantity)`. Trade price is the NPC order's price. After service execution, `finalize_order` updates the sell order's remaining quantity.

`current_market_condition(resource)` — Returns the `Market::Condition` for a given resource string, creating it if it does not exist (`find_or_create_by!(resource: resource)`).

---

### 3.2 `Market::Condition`

**Table:** `market_conditions`

Represents the market state for a single resource within a marketplace. Acts as the parent record for all orders and price history entries related to that resource.

**Associations:**

| Association | Type | Details |
|---|---|---|
| `marketplace` | `belongs_to` | `Market::Marketplace`, FK: `market_marketplace_id` |
| `market_orders` | `has_many` | `Market::Order`, FK: `market_condition_id` |
| `orders` | `has_many` | `Market::Order`, FK: `market_condition_id` — legacy duplicate of `market_orders`; see gap tracker |
| `price_histories` | `has_many` | `Market::PriceHistory`, FK: `market_condition_id` |

**Confirmed fields:**

| Field | Type | Notes |
|---|---|---|
| `resource` | String | Resource name; used as lookup key |
| `price` | Decimal | Current listed price; see `current_price` method |

> **Not confirmed as DB columns:** `supply` and `demand` appear in a code comment as `"etc."` but are not confirmed as actual database columns on this model. Do not treat them as queryable fields until the schema migration is reviewed.

**Key methods:**

`current_price` — Returns the most recent price from `price_histories` ordered by `created_at` descending. Falls back to `10` (integer literal) if no price history exists.

**Open TODO in source:** The model contains an explicit comment: `TODO: Integrate with AIManager for automated buy/sell order listing and placement`. The `AutonomousConstructionManager` does not currently interact with `Market::Condition` directly.

---

### 3.3 `Market::Order`

**Table:** `market_orders`

> **Note on file naming:** The source file is named `market_order.rb` (legacy name) but the class is `Market::Order`. The table is `market_orders`.

**Associations:**

| Association | Type | Details |
|---|---|---|
| `market_condition` | `belongs_to` | `Market::Condition`, FK: `market_condition_id` |
| `orderable` | `belongs_to` | Polymorphic |
| `base_settlement` | `belongs_to` | `Settlement::BaseSettlement`, FK: `base_settlement_id` |

**Enum:**

```ruby
enum order_type: { buy: 0, sell: 1 }
```

> **Status: FIXED.** `Marketplace#find_matching_orders` now uses `new_order.sell?` (enum predicate) instead of the previous string comparison `== 'Sell'`. A regression spec is still recommended before relying on sell-side matching in production.

**Validations:** `quantity`, `order_type`, `resource` — all required.

**Callbacks:** `before_validation :set_resource_from_market_condition` — sets `resource` from the associated condition if not already present.

**Confirmed DB fields:** `quantity`, `order_type` (integer via enum), `resource`, `base_settlement_id`, `market_condition_id`, `orderable_type`, `orderable_id`, `fulfilled_at`, `created_at`.

**Virtual attributes (no DB columns — computed on demand):**

| Method | Returns | Notes |
|---|---|---|
| `price_per_unit` | Float | `NpcPriceCalculator.calculate_bid` (buy) or `.calculate_ask` (sell) |
| `total_cost` | Float | `price_per_unit * quantity` |
| `expires_at` | DateTime | `created_at + 24.hours` |
| `expired?` | Boolean | `Time.current > expires_at` |
| `status` | String | `'expired'` or `'pending'` |

**Key methods:**

`fulfill!` — Sets `fulfilled_at` to `Time.current`. Logs an error if the update fails but does not raise.

---

### 3.4 `Market::PriceHistory`

**Table:** `market_price_histories` `[PENDING — table name not confirmed]`

Referenced by `Market::Condition#price_histories` and `Market::Condition#current_price`. Confirmed fields: `price` (Decimal), `market_condition_id` (FK), `created_at`. Full schema `[PENDING — source file not uploaded]`.

---

### 3.5 `Market::NpcPriceCalculator`

Source at `app/services/market/npc_price_calculator.rb`. Confirmed interface:

| Method | Signature | Used by |
|---|---|---|
| `.calculate_ask` | `(settlement, resource_name, supply:)` | `Marketplace.get_price`, `Order#price_per_unit` (sell) |
| `.calculate_bid` | `(settlement, resource, demand:)` | `Marketplace#find_matching_orders`, `Order#price_per_unit` (buy) |

Source reviewed and confirmed in current tree.

---

### 3.6 `Market::TradeExecutionService`

Source at `app/services/market/trade_execution_service.rb`. Confirmed interface:

| Method | Signature | Notes |
|---|---|---|
| `.execute!` | `(sell_order, trade_volume, trade_price, settlement)` | `settlement` is passed as the buyer entity |

Source reviewed and confirmed in current tree.

---

## 4. Order Lifecycle

```
Player/AI calls place_order(params)
  │
  ├─ params[:price] stripped (price is NPC-determined, not caller-set)
  ├─ params[:volume] renamed to params[:quantity] if present
  ├─ Market::Condition resolved via find_or_create_by!(resource:)
  │
  ├─ Market::Order created via condition.market_orders.create!
  │
  ├─ [If Sell order] find_matching_orders called
  │     ├─ NpcPriceCalculator.calculate_bid → NPC buy price
  │     ├─ trade_volume = min(order.quantity, 1000)
  │     └─ Synthetic NPC OpenStruct returned if price > 0 and volume > 0
  │
  ├─ [If match found] execute_trades called
  │     ├─ TradeExecutionService.execute!(sell_order, volume, price, settlement)
  │     └─ sell_order.quantity decremented by trade_volume
  │
  └─ Returns nil (fully filled) or order (partially/unfilled)

Order expiry: created_at + 24.hours → status = 'expired'
Order fulfillment: order.fulfill! → sets fulfilled_at timestamp
```

**Buy orders are not matched.** `find_matching_orders` returns `[]` for any non-Sell order. Buy-side matching is a confirmed open gap.

---

## 5. `AutonomousConstructionManager`

**File:** `lib/ai_manager/autonomous_construction_manager.rb`

The `AutonomousConstructionManager` executes structured mission plans to build pre-player infrastructure (Development Corporation bases, Lunar Development Corporation facilities, Astrolift systems). It is initialized with a settlement reference and an optional AI service.

**Initialization:**

```ruby
AutonomousConstructionManager.new(settlement, ai_service = nil)
```

`ai_service` defaults to `StubAIService.new` when not provided. **The `StubAIService` is a simulation stub — it is not a real AI service.** It handles only two error string patterns (`'resource'` and `'equipment'`) and returns hardcoded resolution attempts. A production AI service has not yet been implemented.

**`execute_adapted_mission(adapted_mission)` — return value:**

```ruby
{
  tasks_completed:  Integer,   # count of successfully completed tasks
  resources_used:   Hash,      # { resource_name => total_amount } merged across all phases
  structures_built: Array,     # list of structure names built
  ai_interventions: Integer,   # count of AI failure-resolution attempts
  success_rate:     Float      # tasks_completed / total_tasks across all phases
}
```

**Expected mission hash structure:**

```ruby
{
  'name'          => String,
  'target_system' => String,   # stored in context but not currently acted upon
  'phases'        => [
    {
      'name'  => String,
      'tasks' => [
        {
          'name'               => String,
          'required_resources' => { 'resource_name' => amount },  # Hash
          'builds_structure'   => String   # optional; structure name if task builds one
        }
      ]
    }
  ]
}
```

**Construction context (internal, passed between phase methods):**

```ruby
{
  settlement:          @settlement,     # Settlement::BaseSettlement instance
  target_system:       String,          # from mission['target_system']
  available_resources: {},              # populated during execution
  built_structures:    [],              # populated during execution
  current_phase:       0,               # phase index tracker
  start_time:          Time.current
}
```

### Execution Flow

```
execute_adapted_mission(mission)
  │
  ├─ initialize_construction_context(mission)
  │
  └─ For each phase in mission['phases']:
        execute_phase(phase, context)
          │
          └─ For each task in phase['tasks']:
                execute_task(task, context)
                  ├─ SUCCESS (90% probability via rand > 0.1)
                  │     → tasks_completed += 1
                  │     → resources_used merged from task['required_resources']
                  │     → structures_built << task['builds_structure'] if present
                  │
                  └─ FAILURE (10% probability)
                        ai_intervene_in_task_failure(task, result, context)
                          ├─ StubAIService.analyze_task_failure called
                          ├─ RESOLVED (70% probability via rand > 0.3)
                          │     → tasks_completed += 1
                          └─ UNRESOLVED
                                → task counted as failed
```

**Success and intervention rates are simulated with `rand`.** These are not driven by real resource availability, settlement state, or construction logic. This is Phase 3 scaffolding intended to be replaced with real service calls.

### `learn_from_phase_execution`

Logs a learning data hash per phase:

```ruby
{
  phase_name:      String,
  tasks_attempted: Integer,
  tasks_completed: Integer,
  success_rate:    Float,
  context:         String,   # @settlement.location.celestial_body.name
  timestamp:       Time
}
```

Data is currently only printed to log. **There is no persistence of learning data** — no database writes, no knowledge base update. The method is a hook for future AI learning integration.

### `StubAIService`

`StubAIService#analyze_task_failure(task, task_result, context)` handles two failure patterns:

| Error string contains | Resolution method | Additional resources |
|---|---|---|
| `'resource'` | `'resource_reallocation'` | `{ 'spare_parts' => 10 }` |
| `'equipment'` | `'equipment_repair'` | `{ 'tools' => 5 }` |
| anything else | `can_resolve: false` | — |

---

## 6. Market Lifecycle Phases & Pricing Engine Mapping

The bootstrapping economy progresses through distinct phases. Each phase changes which `resource_and_market_logistics.md` pricing rules are active and which price boundaries the AI manager must respect.

### Phase A — Earth Import Dependent (Bootstrap)

**State:** No local production facilities online. Settlement resources are sourced from Earth using the current route- and cargo-specific delivered cost (Earth spot estimate + transport). `INITIAL_TRANSPORTATION_COST_PER_KG = 1320.00 USD/kg` is a legacy bootstrap reference, not a permanent universal rate.

**Pricing engine behavior:**
- `NpcPriceCalculator.calculate_ask` uses the Earth-delivered alternative as a reference for Earth-import-dependent goods. EAP is not the universal valuation for locally produced goods. Canonical EAP and dynamic transport definition: see [Markets, EAP, and GCC/USD Peg](../markets/markets_eap_and_peg.md).
- Warehouse excess threshold is 0.70 in the inspected current `NpcPriceCalculator` default; the older 0.80 value on this page is stale. It is irrelevant in this no-local-production example.
- **GCC ↔ USD peg**: Fixed at `1.0`, quoted 1:1 in GCC. `[PENDING — TARGET DESIGN INTENT]`

**Bootstrapping mechanic:** The EAP ceiling is the economic incentive that makes Luna Pattern facility construction profitable — once local production drops below this cost, the market becomes viable for off-world sourcing.

### Phase B — First Local Production Online (Luna Pattern)

**State:** At least one `water_mining`, `atmospheric_processor`, or equivalent facility is operational at a settlement.

**Pricing engine behavior (per `resource_and_market_logistics.md` §4):**
- **Local Production Override activates**: `NpcPriceCalculator` detects the facility and switches from Earth import ceiling to local cost model (`facility.operational_cost_per_unit + facility.energy_cost_per_unit`).
- NPC ask price drops below 1,320 GCC/kg — players can undercut or match local production costs.
- NPC bid price becomes available for excess output (limited by `npc_capacity = 1000` hardcoded cap).

**Bootstrapping mechanic:** AI Manager's first buy orders enter the market through this pricing regime. Until AI Market ↔ Integration (gap #7 on bootstrapping page) is built, only player traders experience these prices.

### Phase C — Full Sol Market Liquidity (Late Bootstrap / Pre-Player Transition)

**State:** Multiple settlements with local production; Mars cycler hub delivering inter-settlement supply curves; `NpcPriceCalculator` scarcity/abundance scaling fully operational.

**Pricing engine behavior:**
- **Scarcity premium**: Ask price scales upward when local supply is critically low — a dynamic multiplier whose formula is `[VERIFY AGAINST SOURCE — TARGET DESIGN INTENT]`.
- **Abundance discount**: Bid price scales downward when settlement supply is high.
- **[TARGET DESIGN INTENT ONLY]** **GCC decoupling**: If market volume and trade value on the GCC side rival the USD/Earth channel, the fixed peg is dropped. After unpeg, USD and GCC floating rates diverge and seeded blueprint prices drift with play — not frozen to the Earth catalog.
- **Post-float interface roles:**
  - *Luna / L1*: Remain the Earth interface for USD↔GCC exchange and import/export settlement. These are the chokepoints where any residual USD linkage persists.
  - *Off-world settlements*: Trade exclusively in GCC; USD is irrelevant beyond the Luna/L1 interface.

**Bootstrapping mechanic:** AI Manager now responds to real price signals via `AutonomousConstructionManager` → `Market::Marketplace` integration (gap #7). The AI posts buy orders that trigger NPC sell matching (also `[PENDING]`) — the bootstrapping flywheel is complete when the market can self-balance without player intervention.

### Phase-to-Rules Cross-Reference

| Bootstrap Phase | Active Pricing Rule(s) | Source in resource_and_market_logistics.md |
|----------------|----------------------|-------------------------------------------|
| A — Earth Import Dependent | Rule 1: Earth import ceiling (1320 GCC/kg), GCC peg = 1.0 fixed | §1, §2 Rule 1 |
| B — First Local Production | Rule 2: Local production override activates; NPC bid becomes available | §2 Rule 2, §4 |
| C — Full Sol Market Liquidity | Rule 3: Scarcity premium + abundance discount; GCC decoupling (target only) | §2 Rule 3, §7 off-world economics |

---

## 7. AI Manager ↔ Market Integration Status

The `Market::Condition` model contains an explicit TODO: `Integrate with AIManager for automated buy/sell order listing and placement`. As of Phase 3, **this integration does not exist**. The `AutonomousConstructionManager` has no calls into `Market::Marketplace`, `Market::Condition`, or `Market::Order`. The two systems are currently independent.

The intended integration path — where the AI manager posts buy orders for construction resources through the marketplace — is the bridge that will connect pre-player bootstrapping to the live market price signals. This must be implemented before the AI manager can respond to real resource scarcity.

---

## 8. Gap Tracking & Known Issues

- [x] ~~**`find_matching_orders` order_type string comparison bug:** `new_order.order_type == 'Sell'` will not correctly match against the `{ buy: 0, sell: 1 }` enum.~~ **FIXED in source** — now uses `new_order.sell?`.
- [ ] **Buy-side order matching not implemented:** `find_matching_orders` returns `[]` for all non-Sell orders. NPC sell-to-player matching does not exist yet.
- [ ] **NPC buy capacity hardcoded at 1000:** `npc_capacity = 1000` in `find_matching_orders` is noted as a TODO. Should be driven by settlement state or a configurable market parameter.
- [ ] **`supply` and `demand` on `Market::Condition` not confirmed:** These fields are referenced in a comment as `"etc."` but are not confirmed as actual database columns. Schema migration must be checked before any code queries these fields.
- [ ] **`AutonomousConstructionManager` uses `StubAIService`:** All task success rates are simulated with `rand`. No real construction logic, resource checks, or settlement state queries are performed. Full implementation required before production use.
- [ ] **`learn_from_phase_execution` has no persistence:** Learning data is logged only. No database writes or knowledge base updates occur. AI learning is scaffolded but not functional.
- [ ] **AI Manager ↔ Market integration missing:** `AutonomousConstructionManager` does not interact with `Market::Marketplace` or `Market::Condition`. The TODO in `Market::Condition` must be actioned before pre-player bootstrapping can use live market price signals.
- [ ] **GCC decoupling mechanism not implemented:** `GCC_TO_USD_INITIAL = 1.0` enforces the bootstrap peg but no decoupling trigger or volume threshold logic has been found in source. This must be designed and documented before the peg is expected to float.

---

*Last verified against: `app/models/market/marketplace.rb`, `app/models/market/condition.rb`, `app/models/market/order.rb`, `lib/ai_manager/autonomous_construction_manager.rb`, `config/initializers/game_constants.rb` — Phase 3 (Integration & Restoration)*

---

## Architecture Cross-References

> *For deep architectural specs that govern market bootstrapping and AI economic behavior:*

| Topic | Deep Spec |
|-------|-----------|
| Market model architecture | Market Model Architecture (`docs/architecture/ai_manager/AI_MANAGER_ARCHITECTURE.md`, frozen doc) — EVE-style market structure, order matching engine, spread mechanics |
| Economic alignment review | AI Manager Economic Alignment Review (`docs/developer/AI_MANAGER_ECONOMIC_ALIGNMENT_REVIEW.md`, frozen doc) — pricing intent, spread tuning, EAP anchoring |
| Resource decisions logic | Resource Decisions (`docs/architecture/ai_manager/03_resource_decisions.md`, frozen doc) — procurement priorities, inventory thresholds, AI bidding rules |
| Event flow & escalation | Event Flow (`docs/architecture/ai_manager/AI_MANAGER_EVENT_FLOW.md`, frozen doc) / Escalation Architecture (`docs/architecture/ai_manager/RESUPPLY_AND_ESCALATION_ARCHITECTURE.md`, frozen doc) — task lifecycle, crisis routing |
| Data-driven config | Data-Driven Systems (`docs/developer/DATA_DRIVEN_SYSTEMS.md`, frozen doc) — config loading, migration patterns for economic parameters |
