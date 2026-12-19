# Markets, EAP, and GCC/USD Peg — Canonical Specification

> **Code Alignment Status:** `PARTIALLY IMPLEMENTED`  
> *Last Audited:* 2026-11-30  
> *Audit Summary:* Marketplace/order and NPC pricing components exist, and `Tier1PriceModeler` calculates a destination-specific EAP. The Earth-price source is not yet consistently blueprint-driven: the model checks blueprint/material pricing fields first, then legacy fields, centralized `EconomicConfig` values, and finally a rarity estimate. The transport service contains route/category pricing logic, but its infrastructure checks are partly placeholder and its integration into EAP needs verification. Autonomous NPC-to-NPC market formation and complete buy-side matching are not established as complete runtime behavior. A general AI Manager EAP rejection ceiling, settlement-configurable import-fee policy, and GCC unpeg mechanics also remain incomplete or unverified.

> **Wiki section:** Logistics · **Status:** CANONICAL CONSOLIDATION — this page merges the market pair from `resource_and_market_logistics.md`, `market_and_ai_bootstrapping.md`, `financial_engine.md`, and `eap_and_ai_manager_escalation.md`. Each topic below grounds intent in verified code where present; TARGET DESIGN INTENT and OPEN markers are used explicitly.

> **Authoritative sources:**
> - Code: `galaxy_game/app/models/market/`, `galaxy_game/app/services/market/`, `galaxy_game/app/services/economic_config.rb`
> - Constants: `config/initializers/game_constants.rb` (GCC_TO_USD_INITIAL = 1.0, INITIAL_TRANSPORTATION_COST_PER_KG = 1320.00)
> - Config: `config/economic_parameters.yml` (via EconomicConfig)
> - Legacy harvest source: [Resource and Market Logistics](../logistics/resource_and_market_logistics.md), [Market and AI Bootstrapping](../logistics/market_and_ai_bootstrapping.md), [Financial Engine](../logistics/financial_engine.md), [EAP & AI Manager Escalation](../logistics/eap_and_ai_manager_escalation.md)

**Related:** For how the AI Manager actually lives with these numbers (debt-driven austerity, Virtual Ledger clearing, NPC buy/sell bands, stockpile buffer targets), see **[AI Manager Economic Loops](../logistics/ai_manager_economic_loops.md)**.

---

## 1. Currency System — GCC / USD Bootstrap Peg

### Design Intent

Galaxy Game initially uses USD and GCC during the bootstrap phase. The currency/accounting architecture must remain extensible so additional currencies can be introduced without redesigning accounts or transactions.

| Currency | Scope |
|----------|-------|
| **USD** (United States Dollars) | Earth-side commerce, Earth-origin import invoicing, and Earth-connected NPC corporations. Some Earth-based NPCs that operate in space may also hold and accept GCC. |
| **GCC** (Galactic Crypto Currency) | The central space-economy currency for off-world accounts, colony budgets, courier contracts, market orders, and inter-settlement trade. Earth-connected NPCs such as LDC and Astrolift may also hold and accept GCC. |

### Verified Code — Bootstrap Peg

**CONFIRMED in `config/initializers/game_constants.rb`:**

```ruby
GCC_TO_USD_INITIAL = 1.0  # 1 USD per Galactic Credit Coin (GCC) initially
INITIAL_TRANSPORTATION_COST_PER_KG = 1320.00  # USD/kg for Earth import baseline
```

**CONFIRMED in `EconomicConfig` (`app/services/economic_config.rb`):**

- `EconomicConfig.usd_to_gcc_peg` reads from `currency.usd_to_gcc_peg` in `economic_parameters.yml`; defaults to 1.0.
- This is the **single source of truth** for the initial peg value at runtime — no service may hardcode a numeric conversion rate.
- All references must use `EconomicConfig.usd_to_gcc_peg` or its designated successor constant.
- **Verified implementation gap (2026-12-11):** `Financial::VirtualLedgerService.record_in_situ_savings` calculates a USD-valued saving and divides it by a private `exchange_rate_to_gcc` helper that currently returns a hardcoded `100.0`. The active `currency.usd_to_gcc_peg` configuration is `1.0`, so this path does not follow the documented bootstrap peg. The resulting `LedgerEntry` is created with `currency: nil`; whether that is intentional for the `:in_situ_savings` entry type, or whether the amount is intended to be explicitly GCC-denominated, requires a focused audit of its readers and accounting semantics. The 100× valuation discrepancy is visible in the calculation; downstream AI Manager impact is not yet established. See the focused draft task **Virtual Ledger In-Situ Savings Conversion Reconciliation**.
- While the initial peg is 1:1, parties that accept both currencies may settle an obligation in either currency at the pegged value. No conversion is needed to establish equivalent value; the account/transaction must still record the currency actually transferred.
- The peg supports equivalent-value settlement; it does not mean every NPC accepts both currencies or that USD becomes part of the GCC Virtual Ledger. Acceptance is a commercial counterparty policy.

### TARGET DESIGN INTENT — GCC Decoupling (Unpeg)

> **[FUTURE RESEARCH — NOT A CURRENT IMPLEMENTATION REQUIREMENT]** The 1:1 peg is a bootstrap arrangement, not a permanent promise. As the space economy matures, GCC activity may eventually outgrow the Earth-side USD channel that supported the initial buildout. At that point the economy may be ready to support an independently valued GCC and the peg could be removed. The owner has not selected a trigger or threshold; economic volume alone may not establish currency strength or readiness. Research must later consider productive capacity, trade composition, liquidity, reserves, concentration, and the relationship between real economic activity and ledger/credit volume.
>
> After any future unpeg, USD and GCC may have independently determined values, and cross-currency settlement and EAP denomination rules will need to be defined. No exchange-rate model, price-drift rule, transition date, or automatic trigger is selected here.
>
> **Code status:** `GCC_TO_USD_INITIAL = 1.0` is the configured initial peg. No decoupling trigger or independent exchange-rate mechanism exists in the current design described here. Unpegging is deferred research, not a near-term implementation task.

### Exchange-rate implementation boundary — current code audit (2026-12-11)

The current code contains two independent rate mechanisms. This is an implementation fact, not a decision to unify them now:

- `Financial::ExchangeRateService` keeps rates in an instance-local hash. A new instance starts with no configured rates, and a missing pair returns `1.0`. `AIManager::SystemIntelligenceService#local_price_report` constructs it without rates, so that reporting path currently receives parity for unconfigured pairs; it does not read the persisted rate model or the configured peg.
- `Financial::ExchangeRate` is the database-backed directed-pair model. Its `get_rate` also returns `1.0` when no record exists. The current direct application-code call found for `set_rate` is in the cislunar infrastructure Rake task, which persists GCC/USD at 1.0. No synchronization with the in-memory service is implemented.
- `Financial::Bond#total_repaid(exchange_rate_service = nil)` uses a supplied service when a repayment currency differs from the bond currency. The Bond model does not call `Financial::ExchangeRate.get_rate`; with different currencies and no service supplied, this conversion path has no usable service. A complete live bond-repayment orchestration path was not established by this review.

The older architecture task incorrectly described the database model as the bond repayment conversion provider. The current Bond model instead accepts an injected in-memory service, while the database model is separately persisted. Do not infer a working end-to-end bond FX workflow from either model's existence.

**Deferred boundary:** Keep the configured USD/GCC bootstrap peg at 1:1. Do not add synchronization, select a replacement rate owner, or redesign conversion as cleanup. Revisit this architecture before activating additional currencies, non-1:1 rates, or cross-currency settlement that depends on live conversion. That future decision must establish one authoritative rate source (or an explicit separation), missing-pair behavior, inverse-rate policy, rate provenance/administration, and the actual bond and market consumers. A missing, unconfigured currency pair must not silently be treated as parity in a future multi-currency economy.

### GCC as Cryptocurrency — Verified Mining Parameters

**CONFIRMED in `EconomicConfig`:**

```ruby
# cryptocurrency.gcc_mining section (economic_parameters.yml)
gcc_max_supply              => 21_000_000_000   # capped deflationary total supply
gcc_halving_interval_days    => 730               # ~2 years per halving event
gcc_issuance_model           => 'capped_deflationary'
gcc_difficulty_scaling_enabled => true
gcc_initial_block_reward     => 1000
gcc_minimum_block_reward     => 1
```

### VERIFIED — Cryptocurrency Mining Infrastructure

**CONFIRMED files:** `galaxy_game/app/jobs/mine_gcc_job.rb` and `galaxy_game/app/models/concerns/cryptocurrency_mining.rb`. The mining pipeline exists as a working infrastructure layer; the issuance model above applies to it.

### OPEN — GCC classification and issuance authority

This active page currently identifies GCC as **Galactic Crypto Currency** and the economic configuration uses the `cryptocurrency.gcc_mining` namespace. A September 14, 2026 planning/review package proposed describing GCC as a fiat-like virtual-ledger currency and LDC as its sole initial authorized issuer. That package explicitly remained held pending Gemini and owner review; it is not evidence that the proposed terminology or policy was approved.

Until the owner resolves that proposal, retain the current active terminology and configuration names. Do not infer that an LDC-only authorization guard is implemented merely because the mining concern or an LDC account exists. The precise issuer/authorization policy, recipient account routing (satellite, owner, or LDC), eligibility rules for future compute infrastructure, pre-seeding treatment, and distinction between potential hardware capacity and actual authorized issuance remain open. This does not change the established fact that GCC is an account currency, not physical material or cargo.


---

## 2. Earth Anchor Price (EAP) — Earth-Import Reference and Procurement Ceiling

### Owner-confirmed pricing intent

The relevant material/catalog record or blueprint record is the source of the **estimated Earth spot price** for an item or material, depending on what is being shipped. That estimate is the Earth-side anchor input; EAP is then calculated for the destination location. The estimate is reference data, not a settlement import fee and not a precomputed destination price. EAP is an import-equivalent reference, not a mandatory valuation for goods produced locally.

```
EAP(destination) =
  Earth spot price (USD, for the shipped material/product)
  + current transport cost for the selected route and shipped cargo
```

The Earth spot price is the Earth-side reference value for the actual material or finished product being shipped. Transport cost is then added to produce the destination-specific EAP.

**EAP remains the Earth-import reference / ceiling.** However, thin-market NPC seeding may use the **best available landed import path** once non-Earth hubs have real prices (e.g., Luna local print or cost + Luna→Mars transport; L1/depot + leg; local production when viable). Earth spot + Earth→destination remains the Earth-import reference / ceiling for Earth-referenced goods. See [AI Manager Economic Loops](../logistics/ai_manager_economic_loops.md) for the thin-market seed-band behavior and how NPC↔NPC price discovery uses this seed when no reliable local history exists.

### Reference-path selection for thin-market seeding (DIRECTION — owner, 2026-12-01)

**EAP is the Earth-import reference / ceiling:** Earth spot + transport for that specific Earth→destination path. It remains available as the Earth-import alternative/ceiling for Earth-referenced goods.

When a market is thin or has no local price history, NPC seeding uses the **best available landed import-equivalent** (not only Earth→here). The rule set:

- **Compute landed cost** for each candidate route: supplier-price-at-origin + transport-to-destination.
- **Prefer credible inbound paths** once non-Earth hubs have real prices/costs — e.g., Luna local print or cost + Luna→Mars transport; L1/depot stock + leg; local production where viable. Only fall back to the Earth-import ceiling when no better path exists.
- **Select minimum landed cost** among routes that are operationally viable (infrastructure exists and has capacity).
- Use the selected route's landed price as the import-equivalent reference for NPC seeding / thin-market bids.

**NPC seeding example:** A Mars outpost with no local transactions but real Luna→Mars transport data seeds its NPC band from the *Luna-landed* price (80/90 of that value). Once enough local history accumulates, local prints drive pricing and the import band becomes fallback only.

Exact band percentages, "enough history" thresholds, and per-good overrides remain **OPEN**. See [AI Manager Economic Loops](../logistics/ai_manager_economic_loops.md) for the seed-band mechanism and NPC↔NPC price discovery when no reliable local history exists.

### Dynamic transport cost — not a fixed surcharge

Transport cost is a changing input to EAP and to local landed-cost comparisons. The value must be calculated for the relevant route, cargo, and current logistics network; it must not be treated as a permanent universal USD/kg surcharge.

The legacy `INITIAL_TRANSPORTATION_COST_PER_KG = 1320.00` constant is a bootstrap-era reference/baseline, not the permanent cost of every Earth import or every route. A route-aware calculation may account for:

- Cargo category and mass, including differences between bulk materials, manufactured goods, and high-tech cargo.
- Route distance, gravity-well/launch requirements, delta-v or other route-specific movement costs, and available transit options.
- Operational logistics providers and their current rates/capacity.
- Available depots, propellant, refueling, transfer facilities, ships, cyclers, and route throughput.
- Whether a shipment can use an established network leg rather than requiring a dedicated or expensive direct movement.

As the AI Manager builds and operates infrastructure, transport costs should generally fall where that infrastructure provides a real logistics benefit. Examples include launch staging, LEO and L1 depots, locally produced propellant, orbital shipyards, locally built transports, and regular cycler/freight routes. Greater capacity and recurring cargo volume can reduce the allocated cost per unit. This is an economic consequence of infrastructure and logistics capacity, not an arbitrary discount applied merely because a structure has been planned or constructed.

Infrastructure only affects costs when it is operational, connected to the route, supplied, and has usable capacity. Its capital, maintenance, fuel, and operating costs still belong in the relevant economic calculation. Route costs can differ between destinations and can change as the network grows, contracts, or becomes unavailable.

Therefore:
- Recalculate the destination EAP when the relevant route or logistics conditions change; do not assume an item's EAP remains fixed for the life of the blueprint.
- Keep any order-time or transaction-time price snapshot for audit/history, while allowing later quotes to use current transport conditions.
- Include transport on imported inputs when estimating local production costs where those inputs actually travel.
- Allow cheaper local or inter-settlement logistics to reduce local landed costs and NPC pricing even before players participate.
- Do not add transport twice when a supplier price or finished-product reference already includes delivery.

**Code alignment:** `Logistics::TransportCostService` contains cargo-category base-rate selection, configured route modifiers, and a physics-based fallback. It also contains an infrastructure-aware cislunar branch. However, the inspected `in_situ_refueling_available?` method is a placeholder that always returns false, and the route/infrastructure calculation is not yet demonstrated to be fully driven by live infrastructure state or consistently consumed by EAP. The legacy 1320 USD/kg constant remains in the codebase. Treat dynamic infrastructure-sensitive transport as intended direction with partial service scaffolding, not a completed end-to-end feature. Under the initial 1:1 USD/GCC peg, the Earth spot value has the same numeric value in either denomination, so no value conversion is needed to establish the EAP equivalent. The EAP/accounting record should still identify its currency. If the peg is later removed, the applicable exchange rate will be needed when expressing EAP in a different currency.

The intended data coverage is broad: provide an estimated Earth spot price for most tradable materials and products, even where no directly quoted finished-product price is readily available. In those cases, the estimate may be derived from the raw materials in the item's bill of materials or another documented cost basis. The estimate should represent the shipped item's Earth-equivalent value, not add its raw-material value on top of a finished-product value.

For a material commodity such as liquid oxygen (LOX), the material record itself should carry the estimated Earth spot price used when calculating EAP for LOX shipments. A blueprint for a manufactured item may carry a finished-product estimate, or a documented estimate derived from its constituent materials when a suitable finished-product reference is unavailable.

The mass-based valuation is a fallback only when no Earth spot estimate can be obtained. It is not added when an Earth spot estimate exists. For goods produced locally, the AI Manager may instead use a local production-cost/value estimate; locally sourced materials do not need an EAP merely because they are tradable.

### Blueprint price data — intended role and open schema questions

- Store an estimated Earth spot price with the relevant material/catalog record or blueprint data, not in operational data and not as a destination-specific EAP.
- Material commodities such as LOX should have their own estimated Earth spot price in the material record; that value is the Earth-price input when that material is shipped.
- For manufactured items, use a finished-product Earth estimate where available. Where it is not available, derive an estimate from the item's raw-material bill of materials or another documented cost basis.
- The estimate must describe the shipped material/product at the relevant unit and grade. Do not add raw-material value again when the finished-product estimate already includes it.
- Preserve the price basis: currency, unit (for example per kg or per finished unit), material/product grade, and estimate method. A per-unit equipment estimate must not silently be treated as a per-kg commodity price.
- Record provenance and price context where available (source or estimation method, effective date, and confidence/estimate status).
- The precise field name, nesting, and exact bill-of-materials cost treatment remain OPEN. Do not silently impose a schema in this page.

### Earth price source chain (DIRECTION — owner, 2026-11-30)

Pricing order for an item's Earth-side value before transport:

1. **Researched catalog / blueprint Earth price** when a real source exists (material or finished product as shipped). Do not invent placeholder GCC or USD amounts in data files.
2. **BOM rollup** of the item's required materials at each material's Earth price, plus an optional finishing / conversion fee (fee formula remains OPEN; legacy refining factors must not be stacked on top of an Earth estimate that already represents the finished shipped item).
3. **Mass-based last resort** only when neither a catalog price nor a usable BOM path exists (rate OPEN).

Then: **EAP(destination) = that Earth value + route transport to destination.**

**Blank / zero rule:** Missing or 0 purchase cost means "no researched Earth price — compute." Prefer leaving fields blank or explicit 0 over agent-invented numbers. Widespread template defaults (e.g. 2.0 USD/kg) and rarity fallbacks are **not** researched Earth spots and must not be treated as authoritative until materials data are cleaned.

**Free-at-source materials (DIRECTION):** Some materials (e.g. atmospheric N₂ / O₂ on Earth) may intentionally have Earth spot = 0. EAP is still 0 + transport by mass; zero Earth value does not make delivery free.

**Code alignment note (OPEN):** Material v1.6 template stores Earth baseline at `cost_data.purchase_cost` (USD). `Tier1PriceModeler` currently prefers `pricing.earth_usd.base_price_per_kg` then legacy / config / rarity paths and may ignore the template field. Align readers to one canonical path; until then, template prices may not drive EAP. Transport inputs on the template (`import_config.mass_per_unit_kg`, etc.) remain relevant for mass-based costing once consumed by the correct service.

### Verified implementation — current mismatch

`Tier1PriceModeler` accepts a material-data hash and destination. Its current lookup order is:
1. `pricing.earth_usd.base_price_per_kg` (commented as the v1.4+ blueprint/material format);
2. legacy `pricing.earth.base_price_per_kg`;
3. legacy root field `earth_spot_price_usd_per_kg`;
4. `EconomicConfig.earth_spot_price(id)` from centralized YAML;
5. a rarity-based inferred fallback.

Therefore, the code has a blueprint/material-data path, but it does **not** yet guarantee that every relevant material or product supplies the intended Earth spot estimate. The centralized YAML and rarity fallbacks can mask missing catalog data. The current refining-factor application conflicts with the owner-confirmed simple Earth-price-plus-transport model and must be removed from EAP calculation; do not apply it to an Earth estimate that already represents the shipped material or finished product.

```ruby
# Intended EAP calculation
EAP_GCC = earth_spot_price_usd * usd_to_gcc_peg
          + transport_cost_GCC
```

When no Earth spot estimate can be obtained, the model may use a mass-based valuation plus transport as a fallback. The mass valuation rate and exact fallback policy remain OPEN.

### EAP and settlement import policy are separate

EAP is the location-specific Earth-reference-plus-transport benchmark. A settlement's **import fee** is a separate local economic policy applied at the settlement/colony level; it is not a property of the imported blueprint or the unit's operational data, and it is not part of the underlying Earth spot estimate.

The intended separation is:

- **Blueprint/catalog:** estimated Earth spot price and its basis.
- **EAP calculation:** Earth spot price for the shipped item, currency denomination conversion where needed, and transport to the destination.
- **Settlement/colony policy:** whether an import fee applies and its configured rule/value.
- **Authority:** the player, Admin, or AI Manager may configure the policy where their permissions and delegated authority allow. Exact authority boundaries remain OPEN.

A settlement fee may affect the final amount charged to an importer, but it should remain separately identifiable from EAP so that two settlements can use the same blueprint and Earth reference while applying different local policies. Fee type (flat, percentage, category/origin-based), exemptions, who pays, and whether the fee is retained by the settlement remain OPEN.

### Verified Properties

| Property | Detail | Code / intent status |
|----------|--------|----------------------|
| Location-dependent | Transport cost varies by route/destination; EAP is calculated for the requested destination. | `Tier1PriceModeler` accepts `destination:` |
| Material/catalog-dependent | Earth spot estimate belongs with the material record or blueprint/catalog price data for the shipped item. | Owner-confirmed intent; current model has blueprint/material lookup plus legacy/config fallbacks |
| Unit- and grade-aware | Price basis must retain its unit and product/processing grade. | Required design constraint; schema remains OPEN |
| Dynamically destination-calculated | EAP is derived for the destination; an order-time snapshot may be retained for audit. | `Tier1PriceModeler`; verify snapshot persistence path |
| Settlement import fee | Separate configurable settlement policy, not blueprint or operational data. | Owner-confirmed intent; policy implementation not established |
| AI Manager ceiling | EAP is an intended procurement reference/ceiling, not a universal cap on every player listing or every market transaction. | General rejection/enforcement gate remains to be verified; see service status notes |

### Emergency Override — design intent, enforcement unverified

```ruby
# Normal behavior (strictly enforced): cost <= eap  → proceed with purchase
# Emergency override (explicitly logged and tracked): emergency: true  → AI Manager exceeds EAP — logs supply chain failure
```

The AI Manager dislikes emergency imports and adjusts future long-term planning to avoid situations that force them. Every emergency purchase is logged and tracked for chronic gap analysis.

### AstroLift Structural Enforcement

AstroLift (the seeded NPC corporation owning the cycler network) can provide a structural alternative to sellers pricing above EAP: under normal conditions, buyers may wait for the next AstroLift shipment rather than pay more than the delivered import-equivalent reference. This is not an absolute market price cap or a guarantee that waiting is viable in every situation. If a critical need cannot wait for the next shipment and local production, reserves, and other suppliers cannot meet it, the AI Manager's documented emergency override may justify a higher purchase price. The timing and authority for that exception remain to be reconciled with AstroLift's shipment schedule and the settlement's funding constraints.

---

## Local Production Valuation — AI Manager Decision Support

**OWNER-CONFIRMED DESIGN DIRECTION**

EAP is useful for evaluating Earth imports, but it should not be the universal pricing basis for locally sourced materials or locally manufactured products. The AI Manager needs a separate local valuation path so it can decide what to offer when buying and what sustainable price to ask when listing goods, including before a meaningful player market exists.

For a locally manufactured product such as a 3D-printed lunar I-beam, a candidate cost basis is:

```
Unit local production cost =
  (allocated equipment capital cost over useful life
   + allocated lifetime maintenance and replacement costs
   + feedstock and processing costs
   + energy, consumables, labor/robot operations, and facility overhead)
  / lifetime saleable output
```

The equipment investment is amortized across realistic saleable output over its useful production life, not simply divided by calendar years. Maintenance and replacement costs are allocated over the same output basis. Feedstock costs should use the local valuation of the inputs; if those inputs are themselves locally produced, their cost should not automatically be replaced by an Earth EAP.

A local selling-price estimate may add a configured profit margin to unit production cost. Keep **markup** and **profit margin** distinct: for a target margin (m), price = cost / (1 - m); for a markup (u), price = cost × (1 + u). The intended margin policy and allocation details remain OPEN.

### Autonomous pre-player market formation

A market must exist and function before any player visits or trades at a settlement. Player activity is not the event that creates the economy; it is an additional source of supply, demand, competition, and price information.

Before player participation, NPC settlements and corporations should use information already available to the simulation to establish market activity:
- Earth spot estimates and current route-specific EAP for goods that could be imported.
- Blueprint/material BOM information and local production-cost estimates where available.
- Known local resources, extraction and manufacturing capability, inventories, consumption, maintenance, construction plans, and stockpile targets.
- Known transport providers, route availability, depot/refueling capacity, and the current landed cost from peer settlements or Earth.

NPC buyers and sellers should generate real demand and supply from those operating needs and capabilities. Their purchases, sales, production, and inter-settlement shipments should change inventories and financial accounts through the normal transaction/logistics paths. Do not create price history merely by generating a quote or listing; completed trades are the price-discovery evidence.

The 80% EAP NPC buy / 90% EAP NPC surplus-sell figures are a candidate thin-history mechanism, not a locked policy. If adopted, they would seed activity where local transaction evidence is insufficient. NPC-to-NPC activity should be able to create that evidence before players arrive. As reliable local completed transactions accumulate, NPC bids and asks should increasingly respond to the observed local market, local supply/demand, and current landed alternatives. EAP remains a reference for the Earth import alternative, not a permanent local price floor or ceiling on every local trade.

Players then participate in the same market. Their completed trades can influence local price discovery just as NPC trades do; player listings alone do not establish a clearing price. A cheaper player supplier can displace an NPC/import alternative, while a shortage or higher demand can move prices upward. The market should not privilege NPC or player transactions when calculating observed local prices.

**Current implementation gap:** The current market code has marketplace/order models, NPC bid/ask calculation, trade execution, and price-history recording. However, the documented matching path does not provide complete buy-side matching, and autonomous NPC-to-NPC market formation plus the full AI Manager procurement/production/import loop are not established as complete. This section records target behavior, not a claim that autonomous pre-player markets already run end-to-end.

### Location-specific markets and cycler trade

Market conditions are location-specific. Local resource availability, extraction and manufacturing capacity, stockpiles, and settlement needs shape supply, demand, and prices. NPC-to-NPC trade and scheduled cycler shipments connect these markets while preserving differences between locations.

Cyclers are primarily intended to move finished products and materials that cannot be produced locally, or cannot be supplied locally in sufficient quantity or quality. They can also balance temporary shortages and help bootstrap a new location. They should not routinely import fuel or bulk materials that the destination can produce economically. Because fuel is a significant transport cost, local propellant production is preferred when it is viable; imports cover genuine capability or supply gaps.

### How the AI Manager can use the estimates

- **Listing locally produced goods:** use sustainable local production cost as a reference floor, then consider inventory surplus, demand, market history, competition, and the AI Manager's non-competitive mandate. The cost estimate is not a command to force buyers to pay that price.
- **Buying locally available goods:** compare the asking price with the item's operational/use value, the cost and time of producing it internally, available inventory, alternative suppliers, and import-equivalent cost where EAP is meaningful. Do not buy solely because an offer is below EAP.
- **Locally sourced raw materials:** estimate their local extraction/processing economics or useful replacement value. They may be tradable without an Earth reference price and without EAP.
- **Market transition:** before sufficient transactions exist, use documented cost/value estimates as decision aids. As player activity creates reliable supply-and-demand history, observed local market prices should increasingly inform bids and asks.

These estimates guide the AI Manager's own market decisions; they do not impose prices on player listings. Player participation can change local prices through supply, demand, competition, and actual transactions.

**OPEN:** equipment lifetime/output assumptions, capital and maintenance allocation, feedstock valuation, overhead allocation, margin policy, minimum market-history sample/window, and how the AI Manager balances cost recovery against affordability and its survival mandate. This is design intent, not a claim that a complete local production valuation engine is implemented.

---

### Settlement bootstrap, financial capacity, and player-facing market activity

**OWNER-CONFIRMED DESIGN INTENT — connected economic system; detailed mechanisms remain open**

The initial NPC settlement must bootstrap and become operational before players can use it. Its baseline production, workforce/automation, equipment, and management capacity must be sufficient for it to produce what it can locally, operate and maintain its facilities, and sustain essential settlement functions without relying on player participation. This capability is part of the settlement's initial design, not a temporary mode that is removed when players arrive.

Bootstrap imports are a distinct case: an authorized **Virtual Ledger** facility may fund the goods, equipment, and resources required to establish a new settlement. This bootstrap support is not ordinary spendable GCC revenue and must not be interpreted as an unlimited source of funds for routine market activity.

After bootstrap, normal player-facing financial commitments must be backed by available GCC:
- An NPC settlement must not post a market buy order unless it has sufficient available GCC to honor the purchase.
- It must not offer a player mission or contract unless it can fund the promised payout.
- It must not create other payable obligations that exceed its available funds and applicable credit authority.
- Import purchases outside the authorized bootstrap process must be represented in the settlement's ongoing financial position and funding model.

The settlement must also have ways to earn and receive GCC. NPC production and services, exports, and trade can generate revenue; that revenue supports imports, operating expenses, reserves, and purchases from players. Player market purchases, missions, and contracts are intended to circulate GCC to players and create economic activity, but the AI Manager cannot manufacture unfunded demand simply to provide player income.

**Local capability and alternatives protect the NPC economy.** If a settlement has the equipment, inputs, capacity, and time to produce a needed good locally, it should generally use or restore that capacity before accepting an unreasonable player price. Strategic reserves reduce the likelihood that an urgent shortage forces an expensive purchase. Other NPC suppliers and imports provide further alternatives where appropriate. These alternatives are economic choices, not an absolute rule that NPCs never pay high prices: in a genuine emergency, an NPC may accept a higher price when critical need, delivery time, and lack of alternatives justify it. Emergency buying should be exceptional and should inform future reserve, production, and supply planning.

NPCs retain their baseline production and maintenance capability after players arrive. Player participation changes how the AI Manager allocates work and procurement: it may buy goods or services from players, issue funded missions, or redirect its own production capacity to other needs. If player supply becomes too expensive, unavailable, or unreliable, the NPC can return capacity to local production or use another fallback. The goal is not to make NPCs dependent on players, but to create genuine opportunities for players to earn GCC by performing useful work or supplying goods and services the NPC would otherwise provide itself.

**Debt and financial condition influence discretionary decisions.** The settlement's debt load, available cash/GCC, income, operating costs, and repayment obligations should influence expansion priorities and the services it can offer. Greater financial strain should make discretionary expansion, imports, and services more selective; stronger finances can support additional capacity and opportunities. Essential life support, safety, and necessary maintenance remain protected. Exact debt thresholds, credit rules, reserve targets, income sources, and priority formulas are OPEN.

**Design boundary:** The market, production, logistics, treasury, Virtual Ledger, mission funding, and debt/expansion decisions are connected parts of the same settlement economy. They should not be designed as independent systems with contradictory assumptions. The details discussed so far—including 80%/90% EAP bands, a specific procurement sequence, reserve quantities, emergency willingness-to-pay, debt thresholds, and local-versus-player allocation formulas—are candidate mechanisms to evaluate, not locked rules unless separately confirmed. This section records the intended outcomes and constraints, not a claim that the complete loop is implemented.

## 3. NPC Pricing Engine — Two Modes

### Verified Architecture

**CONFIRMED in `Market::NpcPriceCalculator` (`app/services/market/npc_price_calculator.rb`):**

The calculator switches between two pricing modes based on whether mature market data exists:

| Mode | Trigger | Price Basis |
|------|---------|-------------|
| **Cost-based** (bootstrap) | No market history for this resource/settlement | `EARTH_COST + transport` → markup/discount via EconomicConfig |
| **Market-based** (mature) | Market average exists for resource within last N days | Historical price average → markup/discount via EconomicConfig |

### Verified — Cost-Based Pricing (Bootstrap Phase)

```ruby
# calculate_ask(settlement, resource_name, context)  [NPC selling to player]
import_cost = calculate_import_cost(settlement, resource_name)
markup = context[:markup] || EconomicConfig.npc_sell_markup(market_exists: false)
minimum_price = import_cost * (1 + EconomicConfig.npc('cost_based.minimum_profit_margin') || 0.03)
ask_price = [import_cost * markup, minimum_price].max.round(2)

# calculate_bid(settlement, resource_name, context)  [NPC buying from player]
base_cost = is_deep_space ? calculate_extraction_floor : import_cost
discount = context[:discount] || EconomicConfig.npc_buy_discount(market_exists: false)
adjusted_discount = apply_inventory_adjustments(..., discount, ...)
bid_price = (base_cost * adjusted_discount).round(2)
```

### Verified — Market-Based Pricing (Mature Phase)

```ruby
# calculate_ask — market avg with markup, never below cost floor
market_avg = get_market_average(settlement, resource_name)  # last 30 days by default
ask_price = [market_avg * markup, cost_floor].max.round(2)

# calculate_bid — market avg with discount adjusted for inventory levels
bid_price = (market_avg * adjusted_discount).round(2)
```

### Verified — Inventory-Based Price Adjustment (EconomicConfig-driven)

**CONFIRMED thresholds in `economic_parameters.yml` via EconomicConfig:**

| Condition | Multiplier on Bid Price | Config Key | Default |
|-----------|------------------------|------------|---------|
| Inventory < critical threshold | ×1.2 (desperate — pay more) | `inventory_critical_multiplier` | 1.2 |
| Inventory < low threshold | ×1.1 (low stock — pay slightly more) | `inventory_low_multiplier` | 1.1 |
| Inventory normal | base discount (no adjustment) | — | 1.0 |

**CONFIRMED in code:** inventory excess threshold is `EconomicConfig.npc('inventory_high_threshold') || 0.70`.
> **RESOLVED documentation conflict (2026-11-30):** The legacy `resource_and_market_logistics.md` threshold has been reconciled to the current code default of **0.70**. The calculator suppresses NPC buy bids when inventory is above the configured threshold.

### VERIFIED — Settlement Capability Detection

Local production detection uses two checks:
1. `PrecursorCapabilityService.can_produce_locally?(resource_name)` on celestial body
2. `settlement_has_extraction_equipment?` — iterates settlement units for matching output resources

If local production is confirmed, pricing routes to local cost model via `EconomicConfig.local_production_cost(resource_id, maturity_stage)`.

### VERIFIED — Deep-Space Pricing

For settlements not on Earth or Luna, `calculate_extraction_floor()` is used as the base cost instead of Earth import cost. This prevents overcharging deep-space locations based on distant Earth pricing.


### VERIFIED — AI Manager Acquisition Strategy Evaluation

`Market::NpcPriceCalculator.evaluate_strategy(material:, location:, context: {})` is an implemented public class method for AI Manager acquisition decisions. It returns a structured `OpenStruct` containing the selected `strategy_type`, `reference_cost`, a `breakdown` of all three strategies, `feasible?`, and explanatory notes.

The evaluator calculates:

- **EAP:** Earth Anchor Price, including transport to the destination where available.
- **Extraction floor:** a local-production estimate where the material's legacy `pricing.lunar_production.cost_per_kg` override exists or the celestial body reports local production capability.
- **CapEx amortization:** an estimate derived from EAP and the configured `capex_amortization.factor`.

It evaluates all three alternatives, then selects the primary reference according to location: Earth/Luna prefer EAP when available and otherwise fall back to extraction; deep-space locations prefer a feasible extraction estimate and otherwise use CapEx amortization. This is a pricing-strategy evaluation, not a procurement or transaction executor.

The API is used by AI Manager acquisition/decision paths and special-mission handling. Its existence does **not** establish that the complete local-production cost model is finished. In particular, the current extraction estimate still has a legacy material-data override and a capability-based `EconomicConfig.local_production_cost` fallback; it does not yet prove complete feedstock sufficiency, imported-input landed costs, operating costs, maintenance, or production losses. Those remain governed by the open local-production valuation direction below and the focused **Market Local Production Capability and Landed-Cost Reconciliation** draft.

**Code reference:** [`Market::NpcPriceCalculator`](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/app/services/market/npc_price_calculator.rb).

---

## 4. Market Layer — Order Lifecycle & Matching

### Verified Component Map

| Role | Class | Path | Status |
|------|-------|------|--------|
| Market entry point | `Market::Marketplace` | `app/models/market/marketplace.rb` | ACTIVE |
| Per-resource market state | `Market::Condition` | `app/models/market/condition.rb` | ACTIVE |
| Individual trade orders | `Market::Order` | `app/models/market/order.rb` | ACTIVE |
| Price history records | `Market::PriceHistory` | `app/models/market/price_history.rb` | ACTIVE |
| NPC price calculation | `Market::NpcPriceCalculator` | `app/services/market/npc_price_calculator.rb` | ACTIVE |
| Trade execution | `Market::TradeExecutionService` | `app/services/market/trade_execution_service.rb` | ACTIVE |
| Supply chain tracking | `Market::SupplyChain` | `app/models/market/supply_chain.rb` | ACTIVE |
| Market settings | `Market::Settings` | `app/models/market/settings.rb` | ACTIVE |
| Condition updater | `ConditionUpdaterService` | `app/services/market/condition_updater_service.rb` | ACTIVE |
| Transaction fee model | `Market::TransactionFee` | `app/models/market/transaction_fee.rb` | ACTIVE |

### VERIFIED — Order Placement & Matching Flow

```ruby
# Marketplace#place_order(params) → [Market::Order, nil]
place_order(params)
  → prepare_order_params       # strips :price; normalizes :volume to :quantity; resolves Market::Condition via find_or_create_by!
  → create_order               # condition.market_orders.create!(order_params) — creates Market::Order in DB
  → match_orders(order)        # find_matching_orders(order) + execute_trades if matches found
  → finalize_order_return      # returns nil if quantity == 0 (fully filled), order otherwise
```

**VERIFIED:** `:price` is stripped from params inside `prepare_order_params`. Callers must not set price — it is determined entirely by `NpcPriceCalculator` at execution time.

### VERIFIED — Sell-Side Matching (NPC Buy Orders)

```ruby
# Marketplace#find_matching_orders(new_order) for SELL orders only
npc_price = NpcPriceCalculator.calculate_bid(settlement, new_order.resource, demand: new_order.quantity)
trade_volume = [new_order.quantity, npc_capacity].min  # npc_capacity HARDCODED at 1000 ⚠ TODO
return [] unless trade_volume > 0 && npc_price && npc_price > 0
[create_synthetic_npc_order(new_order, trade_volume, npc_price)]
```

- **Enum predicate fix verified:** now uses `new_order.sell?` (enum value `{ buy: 0, sell: 1 }`) instead of the previous broken string comparison.
- NPC bid returns `nil` when inventory is at or above the excess threshold — this causes no match to be found.

### VERIFIED — Buy-Side Matching Status

```ruby
# Marketplace#find_matching_orders(new_order) for BUY orders → ALWAYS returns []
return [] unless new_order.sell?  # buy orders are excluded by design
```

**BUY-SIDE MATCHING IS NOT IMPLEMENTED.** This is a confirmed open gap. NPC sell-to-player matching does not exist yet. See the OPEN section below.

### VERIFIED — Trade Execution Path

`Market::TradeExecutionService.execute!(sell_order, trade_volume, trade_price, settlement)` performs:

1. **Tax collection:** `Financial::TaxCollectionService.collect_sales_tax(seller_organization, gross_revenue, currency)`
2. **Buyer routing:** Checks if buyer is NPC (`settlement.owner.is_npc?`) — routes through `GuaranteedMarketSale.execute(...)` for NPCs; normal fund transfer for player-to-player.
3. **Inventory update:** `seller_organization.remove_inventory(resource, trade_volume)`
4. **Record creation:** Trade record, price history snapshot, supply chain record

### VERIFIED — Order Status Enum & Expiry

```ruby
# Market::Order enum order_type: { buy: 0, sell: 1 }
# All orders expire 24 hours after creation
expires_at = created_at + 24.hours  # status becomes 'expired' when current time > expires_at
```

---

## Player market access, scope, and communications delay

**ESTABLISHED INTENT — 2026-11-21**

The Player Market workspace should use the supplied Python EVE Dashboard market-listing presentation as a structural reference, adapted to GalaxyGame's own economy and visual identity. Its order filters are independent of its geographic scope filters. The order filter set includes **Active**, **All**, **Buy**, and **Sell**. The geographic scope selector should support:

- **Settlement** — the selected/current settlement's local marketplace.
- **System** — markets in the current star system.
- **Galaxy** — markets across the selected/current galaxy.
- **Universe** — markets across all galaxies in the game universe.

Selecting a wider scope requests a broader view of information; it does not grant instant or complete knowledge of every market. Marketplaces are settlement-based and local. A listing or market update from another location becomes visible to the player only after its information has propagated through the communications network to the player's operating location. Results at wider scopes may therefore be delayed, incomplete, or absent where no usable route has delivered the information. Different rows in one view may reflect different source-update and receipt times.

The UI should distinguish the market's source state from the player's received information. Where supported, show the source settlement, source/update time, received time, information age, and delivery/communications status. Do not silently query or expose authoritative current remote market state to make a remote listing appear live. A player may see an opportunity that has already changed or disappeared at its source.

Remote transactions are asynchronous. A player can submit an instruction from their current operating location, but it must travel through the available network to the settlement marketplace that owns the order or transaction. The destination market validates and processes it against its actual state when the instruction arrives. The player then waits for the result to travel back through the network. The order may have filled, expired, been cancelled, or changed before the request arrives; the request may succeed, fail, or partially execute. Local transactions at the player's current settlement do not incur interstellar delivery delay.

The same model applies to remote order creation, modification, cancellation, and other market actions. The exact action authorization, stale-command policy, transaction protocol, and whether any action types can be delegated to local automation remain OPEN; do not assume remote actions are instant.

### Gameplay example: an AWS-adjacent market and fleet operation

A player who enjoys market activity, inter-system trading, and coordinating robot or other space-based fleets might choose to operate from an orbital facility near an AWS / WH station. Depending on the network topology, this location could offer a convenient connection to a neighboring system.

This is an example of a possible player strategy, not a market rule or a prescribed operating model. It does not turn remote markets into local markets or make their listings live. The destination settlement marketplace remains authoritative, and information and actions remain subject to the complete route, including destination-system routing, available relays/carriers, and queueing. Market scope remains Settlement, System, Galaxy, and Universe; a player's choice of base does not change what those scopes mean.

### Central player account, distributed markets, and physical assets

**ESTABLISHED INTENT — 2026-11-21**

The player's ownership and economic records should be manageable through a unified player account/dashboard. The player should not need a separate unrelated account for each settlement or star system. Orders, assets, inventory holdings, balances, transactions, and activity should be discoverable and organized centrally even when they are distributed across many physical locations.

This centralized management view is not a centralized, universally synchronized market. Each order belongs to the marketplace/location where it was placed; each physical asset and inventory remains at its actual location; each local marketplace remains authoritative for its own current state and transaction execution. The player's central view aggregates the latest information that has reached the player's operating location. Remote records may be stale or awaiting delivery, and remote instructions may be in transit. Centralized ownership/management must not imply instant access, instant transfer, or instant remote control.

Most routine player economic activity is expected to concentrate in one primary star system, where local market information and operations are more responsive. Players may also establish operations or move assets into other systems, with occasional wider interstellar activity. The central account preserves a coherent overview of the player's orders and assets across those locations while the communications model continues to govern what the player currently knows and what remote actions have actually reached their destinations.

Market discovery, transaction execution, and physical logistics remain distinct:
- Discovery determines which market information has reached the player.
- Execution occurs at the authoritative settlement marketplace after the instruction arrives.
- Physical goods still require logistics to move from the source location to the intended destination.

The broader market scope selector is therefore an information/discovery scope, not a promise of universal liquidity, instant order matching, or automatic goods delivery.

## 5. Autonomous Construction Manager (ACM) — Pre-Player Bootstrapping

### VERIFIED — ACM Architecture

**CONFIRMED in `lib/ai_manager/autonomous_construction_manager.rb`:**

```ruby
AutonomousConstructionManager.new(settlement, ai_service = nil)
# ai_service defaults to StubAIService.new when not provided

execute_adapted_mission(adapted_mission) → {
  tasks_completed:  Integer,   # count of successfully completed tasks
  resources_used:   Hash,      # { resource_name => total_amount } merged across all phases
  structures_built: Array,     # list of structure names built
  ai_interventions: Integer,   # count of AI failure-resolution attempts
  success_rate:     Float      # tasks_completed / total_tasks across all phases
}
```

### RETIRED / DO NOT USE — StubAIService

**CONFIRMED:** `StubAIService.analyze_task_failure(task, task_result, context)` is a **SIMULATION STUB** used only for placeholder behavior during pre-player development. It handles two failure patterns with hardcoded responses:

| Error string contains | Resolution | Additional resources |
|----------------------|------------|---------------------|
| `'resource'` | `'resource_reallocation'` | `{ 'spare_parts' => 10 }` |
| `'equipment'` | `'equipment_repair'` | `{ 'tools' => 5 }` |
| anything else | `can_resolve: false` | — |

> **RETIRED / DO NOT USE:** `StubAIService` is scaffolding only. A production AI service has not yet been implemented. Do not use for any live behavior. Task success rates are simulated with `rand` (90% success, 70% intervention resolution). No real construction logic, resource checks, or settlement state queries are performed.

### VERIFIED — AI Learning Hook (No Persistence)

`learn_from_phase_execution` logs a learning data hash per phase but **writes nothing to disk or database**. It is a hook for future AI learning integration:

```ruby
{
  phase_name:      String,
  tasks_attempted: Integer,
  tasks_completed: Integer,
  success_rate:    Float,
  context:         String,   # settlement.celestial_body.name
  timestamp:       Time
}
# → printed to log only. No persistence.
```

---

## 6. Market Lifecycle Phases

### Phase A — Earth Import Dependent (Bootstrap)

| Aspect | State |
|--------|-------|
| Local production | None online |
| Pricing engine | Cost-based via Earth reference + current route/cargo-specific transport; legacy 1320 USD/kg baseline is not a universal rate |
| GCC/USD peg | Fixed at `GCC_TO_USD_INITIAL = 1.0`, quoted 1:1 in GCC |
| Warehouse cap | Applies from day one (threshold verified at **0.70** by code) |

### Phase B — First Local Production Online (Luna Pattern)

| Aspect | State |
|--------|-------|
| Trigger | At least one facility (e.g., `water_mining`, `atmospheric_processor`) operational |
| Pricing engine | Switches to local cost model: `facility.operational_cost + energy_cost` |
| NPC ask price | Drops below 1,320 GCC/kg — players can undercut or match local production costs |
| NPC bid available | For excess output (capped by `npc_capacity = 1000` hardcoded) |

### Phase C — Full Sol Market Liquidity (Late Bootstrap / Pre-Player Transition)

| Aspect | State |
|--------|-------|
| Pricing engine | Scarcity premium + abundance discount active |
| GCC/USD peg | **[TARGET DESIGN INTENT]** Peg dropped when off-world volume rivals Earth channel; post-float USD/GCC diverge |
| ACM ↔ Market integration | **[PENDING]** AI Manager posts buy orders through `Market::Marketplace` — currently not implemented |

---

## 7. Trade Infrastructure — Verified Services

### VERIFIED — Tax Collection

| Component | Path |
|-----------|------|
| `Financial::TaxCollectionService.collect_sales_tax(seller, gross_revenue, currency)` | `app/services/financial/tax_collection_service.rb` |
| `TaxAuthority` (base organization) | `app/models/organizations/tax_authority.rb` |

### VERIFIED — Guaranteed Market Sale (NPC Fallback)

| Component | Path |
|-----------|------|
| `GuaranteedMarketSale.execute(player_settlement:, resource:, volume:, bid_price:, ldc_settlement:)` | `app/services/marketplace/guaranteed_market_sale.rb` |
| Used by: `TradeExecutionService` when buyer is NPC | — |

### VERIFIED — Economic Configuration

| Component | Path |
|-----------|------|
| `EconomicConfig` central access (dot-notation via YAML) | `app/services/economic_config.rb` |
| Config source | `config/economic_parameters.yml` |
| Raw constants fallback | `config/initializers/game_constants.rb` |

---

## 8. Cross-Reference Summary Table

| Topic | Canonical wiki page | Code ground truth |
|-------|-------------------|-------------------|
| GCC/USD peg & bootstrap | This page (§1) | `game_constants.rb:GCC_TO_USD_INITIAL`, `EconomicConfig.usd_to_gcc_peg` |
| EAP ceiling formula | This page (§2) | `Tier1PriceModeler.calculate_eap`, `EconomicConfig.earth_spot_price()` |
| NPC pricing engine (bid/ask) | This page (§3) | `NpcPriceCalculator` — cost-based + market-based modes |
| Market order lifecycle | This page (§4) | `Marketplace#place_order`, `Condition`, `Order` enum |
| GCC decoupling target | This page (§1, §6) | **[TARGET DESIGN INTENT]** — no code yet |
| GCC cryptocurrency mining | This page (§1) | `mine_gcc_job.rb`, `cryptocurrency_mining.rb`, config params |
| ACM & pre-player bootstrapping | This page (§5) | `AutonomousConstructionManager` + StubAIService (RETIRED) |
| Market lifecycle phases | This page (§6) | Phase A/B/C mapping to pricing engine state transitions |
| Trade infrastructure | This page (§7) | TaxCollectionService, GuaranteedMarketSale, EconomicConfig |

---

## OPEN — Needs Owner Confirmation

### Open Item 1: GCC Decoupling Trigger Mechanism
- **Question:** What specific volume threshold or scenario event triggers the peg-to-float transition?
- **Legacy source:** Harvested from [resource_and_market_logistics.md §1](../logistics/resource_and_market_logistics.md) and [market_and_ai_bootstrapping.md §2/§6](../logistics/market_and_ai_bootstrapping.md). Both confirm: "PEGGED — TARGET DESIGN INTENT ONLY."
- **Code status:** No decoupling trigger found in any source file. `GCC_TO_USD_INITIAL = 1.0` is permanent in the current codebase.

### Open Item 2: Fee Schedule (Broker/Sales/Surcharge Tiers)
- **Question:** What are the exact fee/tax tiers for NPC buy/sell friction?
- **Legacy source:** Harvested from [Financial Engine §4](../logistics/financial_engine.md). Older notes mention broker/sales/surcharge style tiers.
- **Code status:** `Market::TransactionFee` model exists but specific schedule values are in `economic_parameters.yml` — needs confirmation of which fees apply at which phase.

### Open Item 3: NPC Buy Capacity (Hardcoded 1000)
- **Question:** Should NPC buy capacity be driven by settlement state or a configurable market parameter instead of the hardcoded value?
- **Legacy source:** Harvested from [market_and_ai_bootstrapping.md §3.1](../logistics/market_and_ai_bootstrapping.md). Both pages note: `npc_capacity = 1000` is a TODO in source.
- **Code status:** `Marketplace#find_matching_orders` hardcodes `npc_capacity = 1000`. No config override exists.

### Open Item 4: Buy-Side NPC Matching
- **Question:** When will NPC sell-to-player matching be implemented? What is the scope?
- **Legacy source:** Harvested from [resource_and_market_logistics.md §5](../logistics/resource_and_market_logistics.md) and [market_and_ai_bootstrapping.md §4](../logistics/market_and_ai_bootstrapping.md). Both confirm: "BUY-SIDE MATCHING NOT IMPLEMENTED."
- **Code status:** `Marketplace#find_matching_orders` returns `[]` for all non-Sell orders by design. No implementation planned in current code.

### Open Item 5: `supply` and `demand` on `Market::Condition`
- **Question:** Are `supply` and `demand` actual database columns or just a comment artifact?
- **Legacy source:** Harvested from [market_and_ai_bootstrapping.md §3.2](../logistics/market_and_ai_bootstrapping.md). Comment in model says `"etc."` — never confirmed as DB columns.
- **Code status:** Model fields not verified against schema migrations. Do not treat as queryable fields until migration is reviewed.

### Open Item 6: Order Expiry Sweep Job
- **Question:** Is there an automated job that cleans up expired `Market::Order` records, or do they accumulate in `market_orders`?
- **Legacy source:** Harvested from [resource_and_market_logistics.md §5](../logistics/resource_and_market_logistics.md). "Order expiry sweep job not confirmed."
- **Code status:** Orders have `expires_at = created_at + 24.hours` but no cleanup job found in source.

### Open Item 7: AI Manager ↔ Market Integration
- **Question:** When will `AutonomousConstructionManager` interact with `Market::Marketplace` for live price signal response?
- **Legacy source:** Harvested from [market_and_ai_bootstrapping.md §7](../logistics/market_and_ai_bootstrapping.md). Model contains explicit TODO: "Integrate with AIManager."
- **Code status:** ACM has no calls into market models. `Market::Condition` model still has the integration TODO in source.

### Open Item 8: Resource Category List Completeness
- **Question:** What is the authoritative resource registry for pricing?
- **Legacy source:** Harvested from [resource_and_market_logistics.md §6](../logistics/resource_and_market_logistics.md). Table was based on game design intent, not extracted registry.
- **Code status:** `NpcPriceCalculator.resource_base_price()` has hardcoded base prices for: ibeam (100), aluminum_alloy (50), steel (30), titanium (200), carbon_fiber (150), solar_panel (500), battery (300), fuel_cell (400). All others default to 10.

---

## Migration Log — Page Consolidation

| Date | Action | Legacy pages consolidated |
|------|--------|--------------------------|
| 2026-10-29 | Created canonical markets page, merging all market/peg/EAP wiki material into one authoritative reference | [resource_and_market_logistics.md](../logistics/resource_and_market_logistics.md), [market_and_ai_bootstrapping.md](../logistics/market_and_ai_bootstrapping.md), [financial_engine.md](../logistics/financial_engine.md), [eap_and_ai_manager_escalation.md](../logistics/eap_and_ai_manager_escalation.md) |

All legacy pages remain for backward-link compatibility. This page is the new canonical authority for market, EAP, and peg mechanics.

---

*Last verified against: `galaxy_game/app/models/market/`, `galaxy_game/app/services/market/`, `galaxy_game/app/services/economic_config.rb`, `config/initializers/game_constants.rb`, `config/economic_parameters.yml` — 2026-10-29 consolidation pass.*

---

## Initial market and economic snapshot — ESTABLISHED INTENT (owner, 2026-11-24)

A new universe should begin with a dated economic baseline representing the real-world conditions at game creation wherever useful, available, and meaningfully mappable to GalaxyGame's economic model. This follows the same initialization principle as Sol's astronomical snapshot: start from known reality, derive where the inputs support it, and generate only where information is unavailable.

- Use date-appropriate published market prices, commodity benchmarks, currency/FX rates, energy prices, and other relevant economic indicators where they provide a defensible starting input.
- Record source/provider, observation or publication timestamp, currency, units, market/region, instrument or commodity definition, and any transformations or normalization.
- Do not assume a real-world quoted commodity maps one-to-one to a GalaxyGame resource. Preserve the source value and document the conversion, proxy, or modeled relationship used to establish an in-game baseline.
- Where direct market data is unavailable or unsuitable, derive a starting value from related known costs, supply/demand constraints, production costs, or comparable goods. Mark the result as derived.
- Where neither direct nor defensible derived data exists, generate a plausible initial value within the game's economic constraints and record the method/seed.
- Once the universe is initialized, its markets evolve through GalaxyGame's economy and simulation clock. The external real-world market is not a live feed that continuously resets in-game prices.
- Preserve the original initialization snapshot and provenance so economic behavior can be calibrated against a known baseline and the same starting universe can be reproduced.

The current GCC/USD bootstrap peg and EAP rules remain governed by this page's existing sections. This starting-snapshot policy does not silently change those established mechanics or invent new price values; exact data providers, mappings, coverage, and refresh policy for new-game initialization remain implementation details to validate.

## Architecture Cross-References

> *For deep architectural specs that govern market behavior:*

| Topic | Deep Spec |
|-------|-----------|
| NPC pricing internals & EAP enforcement | `docs/architecture/ai_manager/AI_MANAGER_ROLE.md` — player-first economy layer, EAP ceiling rules |
| Economic config loading pattern | `docs/developer/DATA_DRIVEN_SYSTEMS.md` — YAML/Rails config patterns for economic parameters |
| Blueprint cost schema | `docs/developer/BLUEPRINT_COST_SCHEMA_GUIDE.md` — material → price mapping contract |
| Market condition persistence | [Financial Engine Component Hints](../logistics/financial_engine.md) — ledger/account model details |
---

## EM valuation and AI Manager reference pricing — ESTABLISHED DIRECTION / OPEN DESIGN

**Owner clarification — 2026-11-25**

Exotic Matter (EM) is a special resource for market valuation because there is no directly applicable Earth reference price. EM has no Earth market equivalent from which to calculate an Earth Anchor Price (EAP). Do not invent an EAP for EM or treat the absence of an Earth acquisition price as meaning that EM has no economic cost or value.

The intended approach has two paths to investigate for establishing an initial AI Manager cost/reference price:

1. **Real-world price comparisons:** Research whether real-world materials, services, energy-storage/transfer systems, specialized equipment, or other economically relevant analogues can provide useful comparison points. These are research inputs only; no analogue or conversion formula has been selected.
2. **A modeled cost estimate:** Develop a defensible initial cost estimate for EM where no useful direct price comparison exists. Candidate measurable inputs include harvesting time and labor/operating time, harvester equipment construction and depreciation, maintenance, fuel, transport by mass and route, handling, and storage. Which costs belong in a resource cost floor or AI Manager estimate remains OPEN.

These are alternative or potentially complementary research paths, not approved pricing formulas. Transport cost by mass can be estimated, but transport alone does not establish the value of the resource.

### Transition to market-history pricing

The initial estimate is a bootstrap aid for AI Manager decisions, not a permanent administered player price. As real transactions establish supply-and-demand history, the AI Manager should be able to use an average price derived from that history.

The reference must be usable at the relevant economic location:
- A system-level reference may be useful where the system has a meaningful shared market history.
- A settlement-specific reference may be more appropriate where local supply, demand, access, and inventory differ.
- The appropriate geographic aggregation, history window, minimum transaction volume, treatment of outliers, and fallback when history is thin remain OPEN.

The existing NPC pricing design already distinguishes cost-based bootstrap pricing from market-history-based pricing when a market average is available. Review and reuse that established behavior where appropriate; do not assume the current implementation already supports every desired EM or system-level case. The current market specification describes settlement-oriented history and a default recent-history window. Any broader system/location resolution must be checked against code before being claimed as implemented.

### Player pricing remains independent

Players set their own listing prices. An AI Manager reference price or modeled cost estimate is not a forced player price, price ceiling, or guaranteed sale price. Players may account for their own harvesting and operating costs, choose their own asking prices, and accept the market risk.

A resource that is free to acquire at the source can still carry real operating costs. For EM harvesting, potentially measurable costs include time, equipment investment and wear, maintenance, fuel, transport, handling, and storage. Listing and storage charges also matter: market inventory occupies station or settlement capacity while it remains available for sale. Existing listing-fee, storage-fee, and market rules must be reviewed before specifying how these charges apply; do not invent new fees here.

AI Manager pricing and procurement are distinct from player price-setting. Review the current NPC calculator, order lifecycle, buy/sell behavior, stockpile policy, and procurement paths before refining its EM-specific behavior. The AI Manager may harvest locally, draw on stockpiles, use established internal supply/transfer paths, or procure through markets and imports when local supply is insufficient. It should not depend on players performing most of the harvesting.

### EM supply context

Natural wormholes generate EM. A system that had a natural wormhole can retain a harvestable EM field after the natural connection is gone; harvesting depletes that finite field. Players and AI Manager harvesters may both collect it. EM is needed locally by AWS infrastructure and portals, so harvested EM does not necessarily travel back to Sol. The WTC coordinates AWS supply and replenishment; when local harvesting and stockpiles cannot meet demand, procurement may require market orders or imports.

No EM field simulation, resource quantities, station/portal consumption rates, ejection yields, cost formula, or EM-specific pricing behavior is claimed to be implemented by this documentation.

### OPEN review questions

- Which real-world analogues, if any, provide useful evidence for an initial EM value?
- What simplified cost-estimation method should be used when no useful analogue exists?
- Which operating costs belong in the estimate, and how should equipment cost and service life be represented?
- How should the initial reference be established before EM has meaningful market history?
- What constitutes sufficient transaction volume and history quality to transition to market-derived averages?
- Should the AI Manager use settlement-specific, system-level, or fallback broader market averages in each circumstance?
- How should local scarcity, depleted fields, competing harvesters, transport, storage, and market access affect the AI Manager's procurement decision?
- Which existing listing, storage, handling, and transaction fees apply to player-held EM inventory?
- How should the AI Manager's reference price inform its own bids/offers without constraining player-set prices?

This is an owner-confirmed direction for further design and review. It is not a finalized EM pricing algorithm or an implementation claim.

# Current implementation and open design questions

> **Status:** Documented as it stands today; no design changes are being made in this work. Every detail below was read from source files, config, scripts, or the cost-schema guide. Statements labelled VERIFIED were confirmed by reading that file; statements labelled REPORTED come directly from the owner's description of intent.

## a) EAP formula and refining factors

**VERIFIED:** `Tier1PriceModeler.calculate_eap` in
[galaxy_game/app/services/tier1_price_modeler.rb](galaxy_game/app/services/tier1_price_modeler.rb) computes:

```
EAP = (earth_spot_price_usd * refining_factor) * usd_to_gcc_peg + transport_cost_GCC
```

Where:

* `earth_spot_price_usd` is looked up from `material_data.pricing.earth_usd.base_price_per_kg`, or the legacy path, or `EconomicConfig.earth_spot_price`, or inferred from rarity.
* An explicit `refining_cost_factor` in the material data takes priority (VERIFIED in `determine_refining_factor` of tier1_price_modeler.rb); otherwise the key is inferred from material type (`ore` / category `ore` → `ore_to_metal`; `alloy` → `ore_to_alloy`; presence of `processing.refining_method` → `raw_to_processed`; else `default`). The possible keys and their values are **VERIFIED** in [galaxy_game/config/economic_parameters.yml](galaxy_game/config/economic_parameters.yml):

| Factor name | Value (×) | Meaning |
|---|---|---|
| `default` | 1.0 | No refining applied |
| `ore_to_metal` | 2.5 | Smelting and refining adds 2.5× cost |
| `ore_to_alloy` | 3.0 | Creating alloys adds 3× cost |
| `raw_to_processed` | 2.0 | General chemical processing |
| `water_purification` | 1.2 | Water is relatively easy to purify |
| `gas_liquefaction` | 1.8 | Liquefying gases |
| `components_assembly` | 4.0 | Assembling components from raw materials |
| `electronics_fabrication` | 6.0 | Electronics require precise fabrication |

* The determining logic (VERIFIED in tier1_price_modeler.rb) selects the key by material type: `ore` / category `ore` → `ore_to_metal`; `alloy` → `ore_to_alloy`; presence of `processing.refining_method` → `raw_to_processed`; otherwise `default`.
* `usd_to_gcc_peg` is VERIFIED in economic_parameters.yml as **1.0** (`economy.currency.usd_to_gcc_peg`).
* `transport_cost_GCC` is computed by `Logistics::TransportCostService.calculate_cost_per_kg(from:, to:, resource:)`.

The transport base rates per kg (VERIFIED in economic_parameters.yml) are:

| Cargo category | Rate (GCC/kg) |
|---|---|
| `bulk_material` | 100.0 |
| `manufactured` | 150.0 |
| `high_tech` | 200.0 |
| `specialized` | 250.0 |

Route-specific modifiers from economic_parameters.yml (VERIFIED):

| Route modifier | Value (× base rate) |
|---|---|
| `earth_to_leo` | 0.3 |
| `leo_to_luna` | 0.7 |
| `earth_to_luna` | 1.0 (baseline) |
| `luna_to_mars` | 1.2 |
| `earth_to_mars` | 1.5 |
| `mars_to_belt` | 1.3 |
| `earth_to_belt` | 1.8 |

## b) Price order from the cost schema guide

**VERIFIED** in [docs/developer/COST_SCHEMA_CONSUMPTION_GUIDE.md](docs/developer/COST_SCHEMA_CONSUMPTION_GUIDE.md):

1. **Blueprint `cost_schema` (preferred):** Use `unit_cost_gcc`, `installation_cost_gcc`, `maintenance_cost_gcc_per_year`, `research_cost_gcc_per_level` when present in the blueprint.
2. **Derived Costs (fallback):** Earth Anchor Price `(earth_spot_price × refining_factor) + transport_cost`, or local ISRU.
3. Qualitative fields (`cost_notes`) are for UI only.

The guide states: *"Standardize how services consume blueprint costs: prefer numeric cost_schema fields; fallback to EAP/local ISRU when absent."* When a blueprint carries explicit `cost_schema` fields, those take precedence over any derived EAP value. The full guide is linked above.

## c) Per-unit fields in unit data

**VERIFIED:** Unit operational data files carry the field `base_cost_eap`. The script
[galaxy_game/scripts/inject_economic_data.rb](galaxy_game/scripts/inject_economic_data.rb) class `EconomicInjector.calculate_base_cost_eap` writes a default value when the field is missing. **VERIFIED** formula in the injector:

```ruby
base_cost = mass * complexity_factor * 0.001
```

Where `mass` comes from `unit_data['mass']` or `operational_data.mass`, falling back to 1000.0 when the unit has neither (VERIFIED in [galaxy_game/scripts/inject_economic_data.rb](galaxy_game/scripts/inject_economic_data.rb) line 69). `complexity_factor` depends on `unit_type` (computer → ×2.0, propulsion → ×3.0, life_support → ×2.5, production → ×1.8) with additional modifiers for `processing_capabilities` (+×1.5) and `resource_management` (+×1.2). These are script-generated defaults — not designed or reviewed prices.

The same injector also writes a **VERIFIED** default of `usd_import_fee = 1000.0` when the field is absent from a unit file.

## d) Owner intent (REPORTED)

* EAP means Earth cost plus transport. If a blueprint has no EAP, fall back to transport cost alone. It is used mainly to estimate cost to the owner and to list items on the market.
* Import fees are set by each settlement or colony later. Luna is an Earth settlement. They do not belong in blueprints or unit operational data. No settlement fee system is designed yet.

## e) Open questions (OPEN — design documented as-is, nothing is being changed)

1. **Why was a refining factor built into EAP, and is it the right model for processed goods and components?**
2. Is the order "blueprint EAP, else derived, else transport alone" implemented the way the owner remembers?
3. Should `usd_import_fee` leave the unit_operational_data template and unit files? (Owner: yes, it should be set per settlement.)
4. Should the injector and verify scripts be retired or changed? (The verify script errors when `usd_import_fee` is missing.)
5. Route modifiers are hardcoded Sol-centric pairs and are the wrong shape. Real transfers are dominated by the departure burn, with small corrections after, so transport cost should derive from each craft's propellant for the required delta-v. Cyclers are a separate mode, where the burns belong to the craft that dock and undock. How cost should be calculated is OPEN.

Owner intent (REPORTED): transport cost is fuel use and the value of the cargo. Time is not treated as a cost for uncrewed craft, and most craft are uncrewed. Manned craft are adjusted when they are designed. Transport costs are what funds logistics companies to move cargo. The intent is to develop the model from existing patterns in the space industry and in other shipping companies.

VERIFIED locations where hardcoded route values appear:

- `economic_parameters.yml` (`route_modifiers` block): `earth_to_leo: 0.3`, `leo_to_luna: 0.7`, `earth_to_luna: 1.0`, `luna_to_mars: 1.2`, `earth_to_mars: 1.5`, `mars_to_belt: 1.3`, `earth_to_belt: 1.8`.
- `Logistics::TransportCostService` (transport_cost_service.rb): Earth→Luna special case with in-situ refueling at LEO/Luna (lines ~26–40), plus a route-key lookup and physics-based fallback.
- `Logistics::ShippingCalculator` (shipping_calculator.rb, lines 4–7): its own `LAUNCH_COSTS` table — `'earth_to_leo' => 2700`, `'leo_to_moon' => 4050`, `'earth_to_moon' => 6750` (GCC per kg).
- `Mission::TransitEngine` (transit_engine.rb): the dynamic main path (`calculate_transfer_window` → `compute_transit_days_dynamic` at line 381 and `compute_hohmann_delta_v` at line 323, both from orbital elements); legacy hardcoded constants kept for backward compatibility (lines 458–461) — `earth_to_venus_transit_days: 146`, `earth_to_luna_transit_days: 7`, `earth_to_titan_transit_days: 1388`, `earth_to_mars_transit_days: 259` — used by `fallback_transfer_window` (line 440) which calls `compute_transit_days` (line 478). `compute_transit_days_dynamic` calls `fallback_transit_days` (line 416) when an orbit radius is zero. `compute_transit_days` defaults to 365 days for unknown pairs.

Which of these are actually used in production paths is OPEN.
2. **Is the order "blueprint EAP, else derived, else transport alone" implemented the way the owner remembers?** Need to confirm that tier1_price_modeler and downstream consumers follow this precedence in production code.
3. **Should `usd_import_fee` leave the unit_operational_data template and unit files?** Owner says yes — it should be set per settlement, not stored in unit data.
4. **Should the injector and verify scripts be retired or changed?** The verify script [verify_economic_data.rb](galaxy_game/scripts/verify_economic_data.rb) errors when `usd_import_fee` is missing from a unit, which is the very field the owner says should not live there.

## f) No code or data changes

> **Nothing was changed in code, config, scripts, templates or data as part of this documentation.**


## Local production, regional supply chains, and landed-cost valuation — ESTABLISHED DIRECTION (owner, 2026-12-11)

Whether a material or product can be manufactured locally is determined by the actual production environment and available supply chain, not by a world-specific availability flag embedded in the material record.

Keep these responsibilities separate:

- **Material data** describes the good: identity, properties, composition, and intrinsic processing information. It must not assert that the material is locally available on Luna, Mars, or another world.
- **World/celestial-body data** describes natural resources and environmental conditions, such as deposits, atmospheric constituents, and accessible feedstocks.
- **Supply and inventory** describe what the settlement can actually use: locally extracted resources, existing stocks, and materials delivered or imported through logistics.
- **Installed production capability** describes what the settlement can do with those available inputs: installed extraction and processing units, facilities, recipes/process chains, throughput, and operating constraints.
- **Market pricing** evaluates the complete feasible production path and compares it with the alternative landed cost of importing the finished good.

A product can be locally manufactured using a mixture of local and imported feedstocks. Imported inputs do not turn the finished product into an imported good, but their purchase and delivery costs absolutely contribute to the local product's production cost. The cost comparison must account for the actual source and delivery path of every input, plus local extraction/processing, energy, equipment operation, maintenance/replacement, facility overhead, and relevant production/storage losses. Avoid double-counting transport when an input or supplier price already includes delivery.

For example, Luna can produce methane through a Sabatier chain using hydrogen derived from locally mined PSR ice and CO2 delivered through imports or regional logistics. The methane is locally manufactured; its cost includes the landed cost of imported CO2 as well as local water/ice processing, the Sabatier process, energy, equipment, maintenance, and operating costs. If a local source of CO2 later becomes available, the production cost can change without changing the identity or material definition of methane. Sabatier is an example of a general production-chain model, not a special methane pricing category.

Hydrolox for Luna transports illustrates the complementary regional-logistics effect. Luna can produce hydrogen and oxygen from local water resources, and hydrolox is useful to transports operating in and around the Luna region. Nearby, recurring demand can keep locally produced fuel moving through inventory quickly. Faster inventory turnover reduces the time fuel spends in storage and therefore reduces cumulative boiloff losses; it does not change the fuel's physical boiloff rate. The market and logistics valuation should reflect local production cost, delivery route, demand, storage residence time, and actual losses. A locally supplied fuel can therefore be economically preferable not only because its feedstocks are local, but also because regional use reduces storage and transport exposure.

The market should compare:
- **Local production cost:** all local processing and operating costs plus the landed cost of imported/delivered feedstocks and applicable losses.
- **Finished-good import cost:** the supplier price of the finished good plus its applicable delivery, handling, and logistics costs.

Local production is economically preferable when its complete cost and service characteristics compare favorably with the finished-good import alternative. Production capability and feedstock sufficiency still matter: local capacity may be unavailable, constrained, or insufficient to meet demand, in which case imports can supplement local production. Do not assume that the presence of one local resource makes a complete production chain viable.

Do not require or add a material-level `pricing.lunar_production.available` flag to determine local-production eligibility. A world-specific path such as `pricing.lunar_production` is not an appropriate canonical material schema; it hardcodes one destination into otherwise reusable material data. Likewise, `facility_required` should not be added as a required material field merely to name a particular facility. The production chain and installed capability establish what equipment is needed.

The existing `Market::NpcPriceCalculator` behavior must be reviewed and reconciled with this direction: absence of the legacy `lunar_production` block must not automatically mean local production is impossible. Preserve or replace any useful explicit local-cost override only if it can be expressed without making material availability world-specific and without bypassing capability, supply, inventory, and landed-feedstock-cost evaluation. Do not silently retain a legacy override that produces a misleading price.

This is established design direction. The current calculator/spec reconciliation remains an implementation task; verify the actual supply, inventory, production, and logistics code paths before selecting implementation details. No application code or material JSON was changed as part of this decision.
