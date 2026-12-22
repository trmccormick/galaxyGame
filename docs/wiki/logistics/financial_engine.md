> **Wiki section:** Player · **Status:** short intent page; detail and VERIFY flags live on the canonical market pair below

# Financial Engine

Currency, ledgers, and market friction for off-world play.

> **Code Alignment Status:** `PARTIALLY IMPLEMENTED`  
> *Last Audited:* 2026-11-01  
> *Audit Summary:* Ledger structure exists: `Financial::Account` and `Financial::LedgerManager` are present. However, `LedgerManager.settle_with_usd` body is empty (stubbed). GCC/USD peg value (`GCC_TO_USD_INITIAL = 1.0`) and EAP concept are documented constants but unpeg mechanics and fee schedules remain design intent only.

**Canonical authority:** [Markets, EAP, and GCC/USD Peg](../markets/markets_eap_and_peg.md) is the single current wiki authority for market formation, Earth-price inputs, destination EAP, transport costs, NPC pricing, and GCC/USD peg intent. Older market and bootstrapping documents are historical harvest sources, not parallel specifications.

**Related:** For AI Manager operating decisions, funding questions, and provisional NPC pricing options, see **[AI Manager Economic Loops](./ai_manager_economic_loops.md)**.

---

## Architecture Cross-References

> *For deep architectural specs that govern financial engine behavior:*

| Topic | Deep Spec |
|-------|-----------|
| Ledger/account model internals | Modular Containers (`docs/architecture/core/modular_containers.md`, frozen doc) — core persistence contracts for inventory and containers |
| Cost schema consumption | Cost Schema Consumption Guide (`docs/developer/COST_SCHEMA_CONSUMPTION_GUIDE.md`, frozen doc) — price computation from blueprint data |
| Data-driven config loading | Data-Driven Systems (`docs/developer/DATA_DRIVEN_SYSTEMS.md`, frozen doc) — YAML/Rails config patterns for financial parameters |
| NPC pricing logic | AI Manager Role Spec (`docs/architecture/ai_manager/AI_MANAGER_ROLE.md`, frozen doc) — EAP anchor mechanics, player-first order layer |

> **Cross-link:** For the authoritative pre-player-era logistics routing (Mars cycler hub network, MK1/MK2/MK3 HLT gating, Venus-Luna chemical loop), see **[Station Construction Options](../engineering/station_construction_options.md)**.

---

## Design intent

1. **Two-currency bootstrap** — Earth-side activity uses USD; off-world player/colony activity is denominated in **GCC**. Bootstrap peg starts at **1:1** (`GCC_TO_USD_INITIAL = 1.0`) so blueprints and material data can embed present-day real-world values without fantasy pricing scales.
2. **GCC/USD peg, then unpeg** — During bootstrap GCC trades 1:1 to USD; off-world volume and trade value eventually rival the Earth channel at which point GCC is allowed to float freely. Peg/unpeg trigger remains a `[TARGET DESIGN INTENT]` — no runtime enforcement yet.
3. **EAP reference** — EAP is the destination-specific Earth-reference benchmark: the estimated Earth spot price for the shipped material/product plus current transport cost for the selected route and cargo. The estimate is not a destination price. Under the initial 1:1 peg, USD/GCC denomination does not change equivalent value; record the transaction currency. EAP is an AI procurement reference, not a universal cap on player listing prices. Settlement import fees are separate local policy and are not embedded in the blueprint or EAP.
4. **Local production comparison** — Local production cost is a separate sourcing alternative compared with the delivered Earth-import benchmark; it does not rewrite the blueprint's Earth estimate or change the definition of EAP.
5. **Friction on markets** — Fees/taxes keep automated or high-volume order spam from being free. Exact schedules should be confirmed against code, not copied from old notes alone.

---

### Blueprint Earth estimate and settlement import policy

The estimated Earth spot price is stored with the relevant material/catalog record or blueprint data and supplies the common Earth-side input for EAP calculations at different destinations. The estimate must retain its currency, unit, shipped-item grade, and provenance or estimation basis where available. EAP adds destination transport for the selected route and cargo. Do not apply a refining/processing multiplier to an Earth estimate for the shipped item, add raw-material value on top of a finished-product estimate, or include settlement import fees in EAP. The mass-based valuation is a fallback only when no Earth spot estimate is available. Currency conversion is denomination-only under the initial 1:1 peg; a future unpeg would require an exchange-rate rule.

Import fees are settlement/colony policy, not blueprint purchase data or unit operational data. A settlement may define a fee rule that is applied separately to an import transaction. The player, Admin, or AI Manager may configure it only within their respective authority. Fee type, scope, exemptions, payer, and revenue treatment remain OPEN. See [Markets, EAP, and GCC/USD Peg](../markets/markets_eap_and_peg.md) for the canonical breakdown.

### DIRECTION — Player-facing currency boundary from the legacy dual-economy model

The older dual-economy reference describes USD as the currency for NPC and institutional Earth-side procurement, while player-facing off-world transactions use GCC. It also states that players do not transact directly in USD. The current wiki already establishes the broad Earth-USD / off-world-GCC distinction and that players cannot use the NPC Virtual Ledger.

The exact rule that players never transact directly in USD is retained here as **DIRECTION from the legacy source**, not promoted to a fully confirmed universal restriction. The supported player starting contexts and any future Earth-side player activity should be reconciled before treating this as a hard rule.


## Consortium profit distribution — source-verified transaction mapping (2026-12-19)

The current `Organizations::BaseOrganization#distribute_consortium_profits(consortium)` computes net profit, then iterates active member relationships and calculates each member's share from `ownership_percentage`. For each share it creates a `Financial::Transaction` with:

- `account: consortium.account` — the consortium's source/debit account;
- `recipient: membership.member` — the member organization receiving this share through the polymorphic recipient association;
- `amount: member_share`;
- `transaction_type: :transfer`;
- `currency_id: consortium.account.currency_id`.

The transactions table/model has no `from_organization` attribute. Do not set `recipient: consortium`: the consortium is the source account, while the member is the recipient. The archived task draft that suggested mapping the consortium itself to `recipient` reverses the direction of the distribution.

**Implementation boundary:** the method returns without creating transactions when net profit is nonpositive. The base `calculate_revenue` and `calculate_costs` methods currently return `0.0`; a functioning distribution therefore depends on the relevant organization subtype/implementation supplying meaningful values. The method's presence alone does not establish that all consortium revenue/cost sources or payout scheduling are operational.

## Open options

| Topic | Notes |
|-------|--------|
| When GCC unpegs | Volume threshold vs scripted scenario event — not locked |
| Fee schedule | Older notes mentioned broker / sales / surcharge style tiers; treat as **option** until matched to `Market*` / finance services |
| AI debt pressure | High AI priority on debt repayment must not always fire-sale local markets (see AI Manager page) |

---

## Component hints (verify in code)

Names seen in design notes and related wiki pages (confirm before treating as API):

- Market / trade path: `Market::Marketplace`, orders, conditions, NPC price calculator, trade execution  
- Finance path: transaction ledger / account balances (names vary by age of note)  
- Constants: `config/initializers/game_constants.rb`

---

## What was wrong before

A previous copy of fee/tax tables was stored under `logistics_and_hauling.md` by mistake. Logistics is transport intent; **fees and peg belong here and on the Resource/Market pages.**
