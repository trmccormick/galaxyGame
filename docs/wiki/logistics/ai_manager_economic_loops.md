# AI Manager Economic Loops

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-30 
> *Audit Summary:* Design-intent page with owner-confirmed economic direction. Market/EAP pricing and selected NPC calculator behavior were rechecked against current code on 2026-11-30; the autonomous NPC market loop, complete buy-side matching, end-to-end AI Manager integration, and full local production valuation remain incomplete or unverified. Virtual Ledger details include owner clarifications from 2026-11-29.

**Status**: DIRECTION (with some ESTABLISHED anchors)  
**Last Updated**: 2026-11-16 
**Related**: [Operational and Economic Feedback Loop](../design/operational_and_economic_feedback_loop.md), [markets_eap_and_peg.md](../markets/markets_eap_and_peg.md), [eap_and_ai_manager_escalation.md](eap_and_ai_manager_escalation.md), [resource_and_market_logistics.md](resource_and_market_logistics.md), [financial_engine.md](financial_engine.md)

This page is the wiki home for how the AI Manager interacts with markets, players, debt, inter-entity transfers, and survival priorities. It harvests and consolidates intent from older design notes while adding the austerity, settlement funding, and market-participation options.

Where older material is still valid it is brought forward. Where the new brainstorm extends or potentially conflicts with prior notes, the difference is marked for discussion.

---

## Core Principles

1. The AI Manager is **non-competitive** with players. It does not attempt to undercut or dominate local markets for profit.
2. Its primary mandate is to **keep the base alive** (life support, structural integrity, basic services).
3. The NPC economy and its markets must operate without player activity. Player capital (taxes, docking fees, portal tolls) can support additional discretionary activity, but player absence must not prevent NPC production, purchasing, selling, transport, or local price discovery.
4. The same loops run in the pre-player phase and during isolation (e.g. Eden disconnect). There is no special “player-present” code path required for basic survival.
5. **Local production preferred over importing finished bulk.** Prefer importing equipment/tech and producing locally over long-transit import of consumables and feedstock when local production is viable. EAP is an import-equivalent reference for Earth-sourced goods; it is not the required pricing basis for locally sourced materials or locally manufactured products.

---

## Settlement Bootstrap, Funding, and Player Economic Opportunities

**OWNER-CONFIRMED DESIGN INTENT — connected settlement-economy behavior; mechanisms remain open**

The initial settlement must bootstrap itself before players can use it. The settlement is designed with the production and operational capacity to sustain essential functions, produce locally available goods, and maintain its facilities without requiring players. This is its normal baseline capability, not a fallback capability that only exists before player arrival.

A new settlement may use authorized **Virtual Ledger** funding to import initial equipment, goods, and resources needed for bootstrap. That is distinct from ordinary GCC available for market purchases and player payouts. The Virtual Ledger bootstrap facility must not be treated as unlimited routine operating revenue.

Once operating, the settlement must fund its normal financial commitments:
- It cannot post a buy order unless it has sufficient available GCC to pay for the purchase.
- It cannot offer a player mission or contract unless it can fund the promised payout.
- It cannot create payable market or mission obligations beyond its available funds and applicable credit authority.
- Imports outside the authorized bootstrap process must be reflected in its ongoing finances.

The settlement also needs continuing GCC inflows. NPC production, exports, services, and trade can generate revenue; GCC reserves fund imports, operating expenses, and purchases from players. Player purchases and funded missions/contracts are intended to circulate GCC to players and encourage market activity. They must not be created as unfunded demand.

### NPC self-supply, reserves, and player procurement

NPCs retain their baseline local production and maintenance capacity after players arrive. Where the settlement has the equipment, inputs, capacity, and time to produce a needed good, it should generally use that capability rather than accept an unreasonable player price. Strategic reserves reduce the chance that shortages force emergency purchases. Other NPC suppliers and imports are additional fallbacks when local production is unavailable or insufficient.

This is not an absolute prohibition on high prices. A genuine emergency may justify paying more when a critical need cannot be met through local production, reserves, other NPC suppliers, or timely imports. Emergency purchases should be exceptional and should influence future reserve and supply planning.

When players are available, the AI Manager may buy their goods or services, offer funded work, or redirect its own production capacity to other priorities. If player supply becomes too expensive, unavailable, or unreliable, the settlement can resume that production or use another fallback. NPC self-sufficiency is the foundation that makes player participation an opportunity rather than a dependency.

### GCC, debt, and expansion decisions

Debt load is an input to the AI Manager's decisions, not merely an accounting statistic. Available GCC, income, operating costs, debt and repayment obligations, and reserves should influence how much discretionary expansion the settlement undertakes and which optional services it can provide. Financial strain should make expansion, imports, and services more selective; stronger finances may support additional capacity and player opportunities. Essential life support, safety, and necessary maintenance remain protected.

The connected loop is: production and services support revenue; revenue and authorized bootstrap funding support imports and operations; GCC reserves constrain buy orders and player payouts; debt and financial condition shape discretionary investment and services; and production, procurement, and player activity change the settlement's future supply, revenue, and obligations.

**OPEN:** funding origins and accounting boundaries; Virtual Ledger authorization and limits; reserve targets; treatment of credit and debt; revenue and operating-cost models; emergency purchase criteria; and the decision logic for allocating work between NPC production and player procurement. The 80/90 EAP bands and any particular procurement order remain candidate mechanisms, not locked policy. Do not interpret this page as evidence that the full loop is implemented.

## Earth Anchor Price (EAP)

**ESTABLISHED INTENT** (harvested and restated)

EAP is the price ceiling the AI Manager will pay for a resource at a given location.

**ESTABLISHED INTENT:** the AI Manager owner confirmed that EAP is:

```
EAP(destination) = Earth spot price for the shipped material/product + transport cost to destination
```

- The estimated Earth spot price belongs with the material/catalog record or blueprint data; it is the shared Earth-side input, not a destination-specific price.
- Material commodities such as LOX should carry their own estimated Earth spot price in the material record.
- For manufactured items, use a finished-product estimate where available; otherwise, an estimate may be derived from the raw-material bill of materials or another documented cost basis.
- The estimate must describe the shipped item. Do not add raw-material value again when it is already included in a finished-product estimate.
- Add destination transport costs to calculate EAP. During the initial 1:1 USD/GCC peg, the same value may be expressed or settled in either currency without a value conversion; record the currency actually used. Do not apply a refining/processing multiplier to the Earth estimate.
- Use mass-based valuation plus transport only as a fallback when no Earth spot estimate is available. The fallback rate and method remain OPEN.

The AI Manager's intended procurement ceiling is EAP before any separately identified settlement import fee. The exact enforcement path remains subject to code verification.
- If local player offers exceed EAP, the AI Manager falls back to internal harvest or import rather than accepting the gouge.

### Local NPC trading band (DIRECTION — accepted seed)

When the settlement has excess inventory it is willing to sell, and when it has a deficit it is willing to buy from players:

| Action                          | Price relative to EAP | Notes |
|---------------------------------|------------------------|--------|
| NPC **buys** from players       | **80 % of EAP**        | Thin-market default buy price. Puts some GCC in player hands without paying full import-equivalent or risking settlement bankruptcy. Not a permanent guaranteed floor. |
| NPC **sells** excess to players | **90 % of EAP**        | Discount vs full import cost |
| Hard ceiling                    | **100 % of EAP**       | Above this the AI imports or self-supplies under normal conditions |

This 80/90 band is the accepted bootstrap seed (Luna and similar early hubs). It creates a 10% spread for player/NPC arbitrage while keeping the AI Manager's hard ceiling at full EAP.

**Clarifications (owner, 2026-11-23):**
- EAP is the local import-equivalent reference (Earth spot estimate + destination transport). Any processing already represented in the shipped item's Earth estimate must not be applied again as a refining/processing multiplier. Earth-side references should reflect the condition of the shipped material (e.g. atmospheric N₂/O₂ are not free at the point of industrial use).
- The 80/90 band is for thin or missing market history and to prevent player gouging of NPCs. It is not a permanent market-making spread and not a guaranteed player arb.
- The AI may post affordable, demand-driven buy orders and thereby inject GCC to players; it prefers players to do the work. Paid missions require liquid GCC — without it, no payout missions.
- After markets have real history (including post-Eden reconnection), prefer observed prices inside EAP; retain 80/90 as a thin-book fallback.

The AI Manager will **not** pay above EAP under normal conditions. Emergency override remains the only exception (see markets EAP page and escalation ladder).

Buy orders remain **demand-driven**. The AI Manager only posts a buy order for the quantity needed to reach its target stockpile buffer. Once the buffer is met the order is removed or reduced to daily consumption.

---

## Local Production Cost and Market Decisions

**OWNER-CONFIRMED DESIGN DIRECTION**

The AI Manager needs valuation options for both buying and listing goods so its operations remain economically viable. EAP remains useful for Earth-import comparisons, but locally sourced materials and locally manufactured products may have no meaningful Earth spot price and should not be forced through EAP.

For a locally manufactured item such as a 3D-printed lunar I-beam, estimate unit production cost by allocating equipment investment across its useful lifetime saleable output, then including maintenance and replacement costs, feedstock, energy, consumables, labor/robot operations, and appropriate facility overhead. A local selling-price estimate may include a profit margin. Keep margin distinct from markup: target margin (m) implies price = cost / (1 - (m)); markup (u) implies price = cost × (1 + (u)).

For locally sourced raw materials, use an estimate of extraction and processing cost or a defensible local replacement/use value. A locally produced input should carry its local cost basis into downstream manufacturing rather than automatically inheriting an Earth EAP. Avoid double-counting feedstock when calculating a finished product.

### AI Manager use

- **When listing:** use local unit cost as a sustainability reference, then account for stockpile needs, surplus, demand, competition, market history, and the AI Manager's non-competitive role. Cost is a reference, not a guaranteed market-clearing price.
- **When buying:** compare the asking price with operational value, internal production cost and delay, available inventory, alternative suppliers, and EAP where an Earth import is a realistic alternative.
- **When no market history exists:** use documented cost/value estimates as initial decision aids.
- **As players participate:** let actual local transactions, supply, demand, and competition increasingly determine local prices. These estimates do not control player listing prices.

Equipment lifetime/output, capital and maintenance allocation, input valuation, overhead, margin policy, and market-history sufficiency remain OPEN. This is intended decision support, not a claim that a complete local valuation engine exists in code.

### Autonomous market activity before players arrive

The initial economy is built from known information and NPC behavior, not from waiting for player trades. NPC settlements and corporations should create demand from consumption, maintenance, construction, and stockpile requirements, and create supply from available inventory, extraction, processing, and manufacturing capacity. They should trade with one another and use the available transport network to move genuine surplus to places with demand.

Earth spot estimates and EAP provide an initial delivered alternative for Earth-sourced goods. BOM/material costs and local production estimates provide additional reference information. The 80% NPC buy / 90% NPC surplus-sell bands are a thin-history bootstrap policy. They should not remain fixed once actual local trade history becomes informative.

Completed NPC and player transactions both contribute to local price discovery. Quotes, unfilled orders, and hypothetical cost estimates are not completed market prices. Local inventory, production capability, demand, supply, competing routes, and current landed transport cost should continue to influence NPC decisions even after a market-history threshold is met.

### Transport cost changes as infrastructure develops

Transport is not a fixed surcharge. EAP and landed-cost comparisons must use current route and cargo costs. The legacy 1320 USD/kg constant is a bootstrap reference, not a universal permanent rate.

As the AI Manager establishes operational launch staging, LEO/L1 depots, refueling, propellant production, orbital shipyards, locally built transports, and regular cycler/freight routes, the cost of moving goods along supported routes should generally decline. Increased throughput and recurring shipments can spread fixed logistics costs over more cargo. The infrastructure must actually be operational, supplied, connected, and have available capacity; planned facilities do not reduce prices, and capital, maintenance, fuel, and operating costs must not disappear from the economic model.

This creates an additional price-development mechanism independent of player trades: NPC market prices and local production decisions can change because the network becomes cheaper and more capable. A destination's EAP should be recalculated when route conditions change, while completed transactions retain their historical price snapshot.

**Implementation status:** `Logistics::TransportCostService` has category rates, route modifiers, and a physics-based fallback, but the infrastructure/refueling hook inspected for cislunar pricing is a stub that always reports unavailable. Full live-infrastructure integration and end-to-end EAP consumption remain OPEN.

---

## Virtual Ledger (Inter-NPC / Development Corps)

**DIRECTION — early design; owner clarification (2026-11-29)**

Development Corporations (DCs) are non-profit development organizations. They cooperate with settlements and other NPC organizations to build and sustain infrastructure. Their non-profit status does not make goods or services free.

The current design is closer to a **running corporate credit account** (similar in broad behavior to a credit-card account) than a separate currency or a detailed bilateral invoice-clearing system. The Virtual Ledger allows eligible NPC organizations to conduct valued transactions without requiring an immediate GCC transfer for every exchange. The account balance accumulates the net financial position; transaction records provide the supporting history.

### LDC as central GCC bank and Virtual Ledger overseer

**OWNER CLARIFICATION (2026-11-29)**

The Lunar Development Corporation (LDC) is the founding DC and the central banking organization for the NPC corporate economy. It oversees the Virtual Ledger used by all NPC corporations, including Development Corporations and for-profit NPC corporations.

The Virtual Ledger is shared NPC financial infrastructure, not a DC-only facility. All NPC corporations use it for inter-organization accounting; DCs and for-profit corporations participate under different organizational mandates. The currency architecture must remain extensible rather than hard-coded to two currencies:
- **All NPC corporations** use the Virtual Ledger. GCC is the central space-economy currency and the normal medium for space-side settlement.
- **LDC** oversees the Virtual Ledger and performs the central bank role for GCC in this setup. LDC also conducts Earth-facing business and can hold and transact in USD.
- **DCs** use the same ledger, with their accounts and activity interpreted in light of their development mandate. LDC additionally provides development funding, resources, and support to other DCs.
- **For-profit NPC corporations** use the same NPC financial infrastructure while remaining commercially independent. Earth-connected corporations may hold both USD and GCC; space-focused corporations may primarily use GCC but are not restricted to it.
- **Player corporations** are independent market participants, not subsidiaries of the DC structure. Their precise account/settlement relationship to NPC financial services is not established here and should not be assumed.

USD and GCC are the two currencies currently in view, not an architectural limit. Accounts and transactions must identify their currency so additional currencies can be introduced without redesigning the account/ledger foundations. LDC's central-bank and oversight mandate is specifically for GCC; holding or spending USD for Earth-facing operations does not make USD part of the GCC Virtual Ledger or place general USD banking under LDC. During the initial 1:1 GCC/USD peg, an NPC organization that accepts both currencies may settle an obligation in either at the pegged value; no currency conversion is needed to establish equivalent value. The transaction/accounting record still identifies which currency was actually paid or received. Whether USD-denominated NPC transactions are recorded in the same Virtual Ledger or handled through a distinct currency-accounting path remains OPEN. After any future unpeg, exchange-rate valuation and conversion behavior will need separate definition. Do not invent behavior for currencies not yet introduced.

The exact division between GCC issuance, reserves, account administration, credit policy, and settlement operations also remains to be specified; describing LDC as the central GCC bank does not by itself settle those implementation details.

### LDC diversified Earth-facing revenue and development funding

**OWNER CLARIFICATION (2026-11-29)**

LDC should be able to build a diversified portfolio of Earth-connected revenue streams rather than depending on a single government contract, customer, or commodity. The purpose is to sustain LDC's own operations and create a durable funding base from which it can maintain existing footholds and help establish or expand other Development Corporations.

Potential revenue sources include:

- **Research and material supply contracts:** Supplying lunar-sourced materials to Earth-based research or industrial customers. Helium-3 is one possible example, alongside other materials where a real customer, usable grade, production capability, and economically viable delivery route exist.
- **Leased research and industrial facilities:** Renting laboratory space, clean rooms, workshops, storage, and specialized equipment to universities, government agencies, and commercial research organizations.
- **Scientific infrastructure contracts:** Building, operating, or maintaining remote instruments and installations, such as lunar far-side radio telescopes, observatories, communications relays, and research stations.
- **Data-center services:** Leasing capacity for data storage, processing, communications, and other compute services from lunar or orbital facilities where power, cooling, connectivity, reliability, and customer demand make the service viable.
- **Logistics and support services:** Cargo handling, warehousing, maintenance, local procurement, transport coordination, and other services for Earth organizations operating in space.
- **Lunar products and utilities:** Selling locally produced materials, consumables, power, or other services where LDC has surplus capacity and a customer market.

These are candidate business lines, not a claim that every line is immediately available or profitable. Each requires suitable infrastructure, customers, capacity, and a viable operating and transport cost. Some may begin as contracted services; others may become recurring lease or supply revenue as the lunar foothold matures.

Earth-facing contracts and sales can generate USD. LDC can use those receipts for Earth imports and for payments to Earth-connected suppliers such as Astrolift, which may accept USD or GCC under the initial peg. LDC's space-side services, leases, and NPC trade can also generate GCC. Revenue should be recorded by source, customer, contract or service, and currency actually received.

The AI Manager should evaluate the portfolio as a whole: recurring versus one-time income, customer and commodity concentration, contract duration and renewal risk, operating and capital costs, import and transport exposure, available cash by currency, and committed development obligations. A profitable contract or revenue line should not be assumed to subsidize every other activity automatically; the allocation of surplus between LDC reserves, maintenance, and support for other DCs is a development-policy decision that remains to be defined.

The strategic objective is financial resilience and continuity of the development network, not maximizing LDC's standalone profit. Diversified commercial income gives LDC more ways to maintain its own foothold and provide planned funding, resources, or services to other DCs.

### Example — LDC maintains a NASA lunar far-side radio telescope

NASA contracts LDC to maintain a radio telescope in a crater on the lunar far side. This illustrates LDC's ability to operate across the Earth and space economies while using the initial USD/GCC peg for equivalent-value settlement:

1. NASA pays LDC in **USD** under the maintenance contract.
2. LDC uses USD to purchase imported parts, equipment, and supplies from Earth-side vendors.
3. LDC arranges transport with Astrolift, an Earth-based NPC logistics company that is expected to accept both USD and GCC because it operates across the Earth and space economies.
4. LDC and Astrolift may settle the transport charge in either currency at the initial 1:1 peg. If LDC pays in USD from the NASA contract revenue, no conversion is needed to establish the equivalent GCC value; if it pays in GCC, the same pegged value applies.
5. Each account and transaction records the currency actually used. The agreed obligation is settled once, not counted as two separate currency amounts.

The parties' acceptance of both currencies is a commercial settlement choice supported by the initial peg, not a claim that USD becomes part of the GCC Virtual Ledger. Once GCC is unpegged, the parties will need a defined exchange-rate/valuation rule for cross-currency settlement.

This example is an external Earth-funded service contract, not a claim that NASA participates in the NPC Virtual Ledger. It demonstrates LDC's own ability to receive USD, buy Earth imports, and procure space-side services while retaining its separate GCC banking/ledger role.

### Normal GCC payment and Virtual Ledger credit

- NPC corporations and settlements should receive **GCC when it is available** and using it does not compromise critical operating reserves.
- When immediate GCC payment is unavailable or the transaction is permitted to use the Virtual Ledger, the transaction is recorded against the participating organizations' account balances without requiring an immediate movement of liquid GCC.
- The goods or service still changes hands through the normal inventory and logistics systems. The ledger does not move physical goods or create transport capacity.
- The transaction retains its agreed value. Deferring GCC settlement does not make the goods or service free, and should not change the transaction price.
- Virtual Ledger balances accumulate until the organization settles or reduces its outstanding balance through the defined financial process. The ledger is not a new spendable currency and must not mint GCC.
- GCC remains the normal settlement medium for space-side activity, but an NPC counterparty that accepts both currencies may also accept USD at the initial 1:1 peg to settle an obligation. No value conversion is required while the peg holds; record the currency actually transferred. After unpegging, cross-currency settlement rules must be defined.

### Example — AstroLift buys LOX at Luna

AstroLift needs LOX from the Luna settlement, while Luna needs AstroLift to transport a shipment.

1. AstroLift receives the LOX and Luna's inventory is reduced through the normal transfer.
2. The LOX purchase is valued at the agreed market price.
3. If AstroLift has sufficient liquid funds and the parties accept the currency, it may pay Luna in GCC or USD at the initial 1:1 peg; no conversion is needed to establish equivalent value.
4. If the transaction uses the Virtual Ledger instead, the value is recorded against the organizations' running account balances; no immediate GCC transfer is required.
5. The transport service is separately valued and recorded in the same way.
6. Each organization continues to operate with its accumulated balance. When funds become available, an accepted currency may settle the obligation at the initial peg; the ledger/account records the actual payment currency and reduces the outstanding balance.

The Virtual Ledger therefore supports continuing NPC commerce and deferred financial settlement. It does not require every trade to be represented as a separately managed bilateral loan, invoice, or barter agreement.

### Grants and non-repayable development support

A grant is explicitly designated development support and is not treated as an ordinary priced purchase or service. The AI Manager must distinguish a grant from normal ledger-recorded trade. DC non-profit status alone does not make its supplies grants.

### Economic health and AI Manager awareness

**OWNER CLARIFICATION (2026-11-29)**

The primary purpose of the Virtual Ledger for AI Manager operations is to make the economic condition of each NPC organization visible. The running balance and transaction history help the AI Manager recognize when an organization—particularly a settlement—is consistently consuming more value through its operating needs than it generates through production, sales, and services.

That imbalance should influence operational decisions. The AI Manager may need to find ways to generate more liquid GCC, increase useful or saleable production, improve utilization, reduce avoidable costs and imports, defer discretionary expansion, or otherwise adjust what the base is doing. The balance is an input to those decisions, not an automatic shutdown trigger.

The response must reflect the NPC's role and mandate; NPCs are not all Development Corporations:

- **Development Corporations:** May intentionally invest ahead of revenue while establishing infrastructure and productive capacity. A deficit can be consistent with their development mandate, and assistance from other organizations may be appropriate. The AI Manager should still monitor whether the investment and support remain justified.
- **Operating corporations:** Should be assessed against the sustainability of their actual business activity, such as whether logistics, manufacturing, or supply operations generate enough value to support their costs.
- **Settlements:** Should be assessed against ongoing life-support, maintenance, production, import, and development needs. Persistent operating shortfalls may call for more useful production, lower expenses, local substitutes, or a change in priorities.
- **Supporting organizations:** May provide GCC, goods, or services to another NPC when that support is consistent with their own mandate and the wider development plan. Assistance does not erase the recipient's underlying economic condition.

A negative balance is therefore a signal whose meaning depends on organizational purpose, planned investment, operating performance, and available support. The AI Manager should protect essential survival operations while looking for a sustainable way to improve the organization's position. This is economic decision support, not a detailed debt-collection or banking simulation.

### Development footholds and shared economic viability

**OWNER CLARIFICATION (2026-11-29)**

A Development Corporation's purpose is to establish and maintain a foothold that gives players practical access to a world. Its success should therefore not be judged solely as an isolated, profit-maximizing business. Keeping the foothold viable is in the shared interest of the DC, future player operators, NPC commercial partners, and the wider regional economy.

The foothold creates value beyond its own direct production:
- **Player access:** Player corporations can lease space and use established facilities rather than build an entire base before beginning operations.
- **DC revenue:** Leases and paid services—such as power, life support, storage, docking, and other infrastructure—can provide recurring GCC income to offset operating and development costs.
- **Commercial opportunity:** Logistics, mining, manufacturing, and other for-profit NPCs may invest in or support the DC or its settlement when a functioning foothold enables their own routes, workforce, customers, supply chain, or other commercial interests.
- **Regional development:** A viable foothold creates a market, supports trade and services, and can make nearby operations more practical.

This support is not limited to grants or non-profit assistance. It may be an ordinary commercial investment, lease, purchase, service contract, or other mutually useful relationship. The supporting NPC's decision should reflect its own mandate and expected strategic or commercial benefit; for-profit status does not rule out supporting infrastructure that it depends on.

Accordingly, AI Manager economic-health decisions should consider the DC's development mandate and the network of organizations and players that benefit from the foothold. A temporary deficit may be justified while access, facilities, customers, and revenue streams are being established. The AI Manager should look at direct revenue, leases, service income, production, operating costs, committed support, and regional dependencies together. A foothold's viability is a shared strategic outcome, not a requirement that every DC activity immediately show a standalone profit.

The specific lease, service-pricing, investment, and support mechanisms—and how their value is represented in the Virtual Ledger—remain OPEN. This records design intent, not an implemented economic system.

### Existing implementation and design gaps

The current code is built around per-entity, per-currency Financial::Account balances. NPC organizations and colonies can overdraw; Account#transfer_funds moves the recorded balance between accounts and records transactions. Financial::LedgerEntry and VirtualLedgerService provide an additional record of NPC/off-market transfers, including goods-transfer entries. The current implementation therefore has account-balance and transaction-history foundations; it should not be described as having no ledger accounting.

However, the full intended economic behavior still needs review:
- The NPC account overdraft permission currently has no explicit credit limit in the inspected Account#can_overdraft? logic.
- The current VirtualLedgerService.record_transfer records an audit entry; it does not itself implement the complete transaction/payment policy.
- LedgerManager.reconcile_npc_debts is skeletal, and settle_with_usd is an empty stub.
- The existing code does not establish the full rules for when liquid GCC must be used versus when ledger credit is permitted, how balances are periodically settled, or how debt severity changes AI Manager priorities.
- The existing ledger entry scope and entry types also need review before treating them as a complete NPC accounting history.

Treat the Virtual Ledger as an early running-balance credit design with partial code foundations, not as a completed credit-card workflow. Do not add a bilateral receivable/payable subledger unless later requirements show that account balances and transaction history are insufficient.

**OPEN**
- What minimum economic indicators and history does the AI Manager need to distinguish a temporary development investment from a persistent operating shortfall?
- How should the AI Manager evaluate sustainability differently for Development Corps, operating corporations, settlements, and supporting organizations?
- What assistance or inter-organization support is appropriate, and how should it influence the recipient's operating decisions?
- What lightweight GCC reserve, credit, and settlement behavior is needed to support those decisions without building a full banking simulation?
- How should goods and services be represented in transaction history and linked to inventory transfers?

### Current setup review — funding limits, currency boundaries, and settlement gaps

The current design intentionally uses Earth-facing business to help bootstrap the space economy, but Earth revenue is not an unlimited external subsidy. LDC's USD income depends on actual customers, contracts, capacity, and viable delivery costs. Its GCC activity depends on the developing space economy. LDC and other DCs must therefore be assessed against available funds, operating reserves, committed development obligations, and the value of the footholds they support—not treated as having unlimited credit or an automatic Earth bailout.

The initial 1:1 USD/GCC peg makes early cross-economy commerce easier for counterparties that accept both currencies. It does not merge the currencies, make every NPC a dual-currency counterparty, or automatically convert USD contract revenue into GCC. The accounting path must preserve the currency actually received or paid. The unresolved USD-denominated NPC transaction path is especially important because LDC's Earth income and its GCC central-bank role are separate responsibilities.

The code gaps already identified above need a focused review before the running-account design can be treated as operational: the overdraft path has no explicit credit limit in the inspected logic; VirtualLedgerService records audit information but does not implement the complete payment policy; debt reconciliation is skeletal; and the USD settlement method is an empty stub. The exact relationship between account balances, transaction history, ledger entries, liquid GCC transfers, and later settlement must be established without expanding this into a full bilateral banking system unless the simpler model proves insufficient.

**OPEN review questions**
- What minimum liquid GCC reserve should each NPC retain before an otherwise eligible transaction may use its running Virtual Ledger balance?
- What lightweight credit/overdraft limits, if any, are needed by organization type, and who authorizes exceptions?
- What is the intended accounting and settlement path for USD-denominated NPC activity: the same multi-currency account/ledger foundation or a distinct Earth-side path?
- How are obligations settled when the payer and payee accept different currencies, particularly after the initial peg no longer applies?
- What reports or indicators let the AI Manager distinguish LDC's available operating capacity from funds already committed to other DCs and footholds?
- What conditions would justify reducing, pausing, or redirecting LDC support without undermining essential infrastructure or the wider development network?

The long-term possibility that GCC economic activity grows beyond the Earth-side channel is a separate maturity question. It may eventually justify researching removal of the 1:1 peg, but no volume threshold, date, exchange-rate mechanism, or automatic transition is selected here. Treat unpegging as future research, not a current implementation requirement.


## Stockpiles and Target Buffers

**DIRECTION**

Every settlement maintains target stockpile levels for critical resources (O₂, water, structural panels, power components, etc.).

- The AI Manager calculates deficits against these targets before deciding whether to post a player buy order, run internal harvesters, or request a ledger transfer.
- Deep stockpiles are the primary shock absorber so the base does not live hand-to-mouth.

**DIRECTION**

The AI Manager prioritizes stockpiles and spare parts for items that cannot yet be produced at the settlement. Local self-sufficiency is the long-term goal, but infrastructure is slow and costly to build, so early bases must carry buffers of non-local critical goods against import delays, orbital windows, player inactivity, and isolation events. Deep buffers prevent the base from living hand-to-mouth while local production capacity is still being established.

**OPEN**
- Default buffer durations (example starting point: 30-day survival, longer expansion reserve).
- Which resources are treated as critical vs discretionary.

---

## Operating Modes

### Standard / Solvent Mode
- Full services maintained.
- Player buy orders posted for deficits at ≤ 80 % EAP.
- Discretionary missions and standing rewards available when liquid GCC is present.
- Expansion and civic upgrades proceed according to the settlement’s planned blueprint.

### Austerity / High-Debt or Zero-Capital Mode
**DIRECTION** (owner, 2026-11-04: with high debt the AI Manager runs its harvesters, does not buy, does not offer missions, and may raise taxes or take other steps to get out of debt; it can still export. Everything beyond that is a Gemini suggestion, not confirmed.)

Triggered when Virtual Ledger balance falls below a warning threshold or liquid GCC reaches zero.

Actions (in priority order):

1. Stop placing buy orders and stop offering discretionary missions (the base has no capital to pay for either).
2. Activate (or keep running) internal harvesters (PVEs, TEUs, skimmers, etc.).
3. Redirect production to **export**. Physical goods are shipped to solvent hubs; value is credited to the Virtual Ledger (or converted to GCC) to pay down debt.
4. Raise taxes and fees (docking, warehouse, tolls) to generate liquid GCC. Which fees, and how much, is OPEN.
5. Freeze non-essential expansion and cosmetic upgrades.

Goal remains survival and return to solvency, not liquidation of the base. Physical plant is preserved.

**Discussion point**: This austerity package extends the existing 6-step escalation ladder (post order → mission → market scan → self-manufacture → import → emergency). It describes what happens when even the emergency steps cannot be funded. Confirm that the ladder and this austerity state are intended to compose cleanly rather than conflict.

### Zero-Capital Edge Case
When liquid GCC is literally zero:
- The base cannot post buy orders or pay mission rewards.
- It continues to run existing physical assets and export product.
- It can still collect mandatory fees from visiting players.
- Distressed asset sales or exclusive mining rights become possible player opportunities.

---

## Pre-Player / Autonomous Bootstrapping

**DIRECTION**

The exact same loops run when no players are present.

- New footholds start with zero liquid GCC.
- They extract via internal assets, build stockpiles, and export surplus via the Virtual Ledger to establish baseline credit.
- Once stockpiles and planned civic capacity are reached, the settlement opens for human immigration (mini-portals powered, public services online).
- Luna and other early hubs follow this path under LDC direction before players arrive.

This ensures the universe is already alive and has economic history when the first players log in.

---

## Pre-Player Regional Market Formation and Cycler Trade

**OWNER-CONFIRMED DESIGN DIRECTION**

During the pre-player period, the AI Manager should establish functioning markets through production, purchasing, sales, and trade among NPC settlements and corporations. The objective is not merely to assign initial prices: NPC activity should create supply chains, inventories, trade flows, and transaction history before players arrive.

Markets should be location-aware. Each settlement's economic conditions emerge from the resources and materials available there, its extraction and manufacturing capabilities, its current stockpiles, and its operational and expansion needs. The same material can therefore have different availability and market value at different locations. NPC-to-NPC trades help connect these local economies and reveal where genuine surpluses and shortages exist.

### Cycler role in regional trade

Cyclers provide a way to balance markets between worlds, but their primary economic purpose is to transport finished products and materials that cannot be produced locally (or cannot be produced in sufficient quantity or quality). They should not routinely carry bulk inputs or fuel that a destination can produce economically for itself.

- Prefer local extraction, processing, and manufacturing when viable.
- Use cyclers to move non-local materials, specialized components, finished goods, and goods needed to cover a real local production shortfall.
- Use imports to address shortages, bootstrap local capability, or balance uneven regional supply—not as an automatic substitute for local production.
- Fuel is a major logistics cost. Avoid importing propellant that a location can produce locally at viable cost and scale; import it when local production is unavailable, insufficient, or operationally uneconomic.
- Cycler capacity and schedules can influence local availability and prices, but should not erase the economic differences between locations.

Pre-player NPC transactions establish the initial market history. Once players arrive, their listings and purchases add competition and demand; actual transactions should increasingly influence local prices. AI Manager cost and value estimates remain decision aids, not controls over player prices.

**OPEN:** trade routing and settlement matching, NPC counterparty selection, shipment scheduling and capacity allocation, transaction-history windows and minimum sample sizes, and the thresholds for choosing local production versus interworld import. This is design intent, not a claim that the full regional trade/cycler economy is implemented.

---

## LDC Role (Founding Development Corporation and GCC Central Bank)

**OWNER-CONFIRMED ROLE / OPEN OPERATING RULES**

- The Lunar Development Corporation is the founding non-profit Development Corporation. Its mandate is to establish and sustain the initial foothold and help establish or expand other DCs.
- LDC is the central banking organization for GCC in the NPC economy and oversees the shared Virtual Ledger used by all NPC corporations, including for-profit NPC corporations. This does not make those corporations LDC subsidiaries.
- LDC may also conduct Earth-facing business and hold USD. Its USD commercial activity is distinct from its GCC central-bank mandate; it does not make USD part of the GCC Virtual Ledger or place general USD banking under LDC.
- LDC can support other DCs through funding, resources, equipment, services, or other development assistance. This support is bounded by its available resources, income, commitments, and the wider development plan; it is not an unlimited funding pool.
- LDC's diversified Earth-facing revenue and its space-side GCC activity can both support its operations and development mandate. See **Virtual Ledger → LDC diversified Earth-facing revenue and development funding** above.

Earlier design notes described LDC as the GCC mint and proposed tying issuance to physical infrastructure growth and verified expansion. That is not sufficient to define the current issuance mechanism. Treat issuance authority, authorization, reserves, supply controls, and the relationship between issuance and economic activity as OPEN until researched and reconciled with the current financial code and owner decisions.

**OPEN**
- Exact GCC issuance and authorization rules, reserve policy, and controls on supply.
- How LDC allocates available resources between its own reserves and operations, existing footholds, and support for other DCs.
- Player corporation charter process and whether/how player organizations may receive LDC development grants.
- Detailed inter-corporation sponsorship, investment, and assistance mechanisms.

---

## Player Interaction Summary

| Condition                          | AI Manager Behavior                                      | Player Opportunity                          |
|------------------------------------|----------------------------------------------------------|---------------------------------------------|
| Solvent + player supply ≤ 80 % EAP | Buys from players, suppresses own harvest                | Reliable local sales, standing gains        |
| Player price > EAP                 | Rejects local offers, imports or harvests itself         | Must undercut or find other markets         |
| High debt / austerity              | No buy orders, no missions, exports product, raises fees | OPEN: what players can do for a broke base (owner has not confirmed) |
| Zero players                       | Full autonomous harvest + export loop                    | Arrive into an already-functioning economy  |

---

## Relationship to Existing Escalation Ladder

The 6-step ladder in `eap_and_ai_manager_escalation.md` remains the normal procurement sequence under solvent conditions. The austerity mode described above is the state the AI Manager enters when it can no longer fund even the later steps of that ladder. The two are intended to compose: ladder first, austerity when capital is exhausted.

If this composition is incorrect, the conflict should be resolved explicitly rather than left implicit.

---

## Implementation Notes (for later thin tasks)

- Market evaluation and order posting should be deterministic and cheap (background job or settlement tick).
- Virtual Ledger transfers should be recorded as first-class transactions that can later be audited or amortized.
- Austerity mode is a state-machine flag that overrides normal procurement and mission dispatch.
- Stockpile buffer targets and the precise 80/90 numbers need confirmation before code work.

All items not explicitly marked ESTABLISHED remain **DIRECTION** or **OPEN** until accepted.
---

## EM supply, stockpiles, and location-aware procurement — ESTABLISHED DIRECTION / OPEN DESIGN

**Owner clarification — 2026-11-25**

EM is an operational supply requirement for AWS infrastructure and portals. The WTC coordinates AWS supply so stations can maintain the EM stock they need. Expected station demand should become reasonably predictable once station establishment and operating requirements are quantified. Early harvesting should build station reserves ahead of or during network buildout.

The AI Manager should not rely on players to perform most EM harvesting. It can deploy its own EM harvesters to collect from natural-wormhole-derived fields and supply stations locally. Players remain free to harvest the same fields and sell EM through the normal player market. Player harvesting therefore contributes to supply but is not a prerequisite for AI Manager operations.

When local field supply and station stockpiles cannot meet demand, the AI Manager can use the established economic/procurement paths, including market orders and imports, subject to the existing market rules and its authority/budget constraints. EM does not use EAP because there is no Earth reference price for it.

### Initial cost estimate and market-history transition

The AI Manager needs a usable initial EM cost/reference estimate before meaningful EM market history exists. Two research paths are open:

1. Compare EM with relevant real-world materials, equipment, services, or other economic analogues where comparisons are defensible.
2. Develop a simplified modeled cost estimate from measurable operating inputs where no useful Earth price comparison exists. Candidate inputs include harvesting time, equipment investment/depreciation, maintenance, fuel, transport, handling, and storage.

No analogue, weighting, formula, or initial value is selected. Once sufficient actual supply-and-demand transactions exist, the AI Manager should use a market-history average as its reference. The reference may need to be specific to a system or settlement because local availability, demand, transport, and market access can differ. History windows, minimum sample requirements, geographic aggregation, and thin-market fallbacks remain OPEN.

This is an AI Manager decision aid, not a player price control. Players set their own listing prices. The AI Manager's own bids, offers, and procurement decisions must follow the existing NPC market design; inspect that implementation before specifying EM behavior. Do not assume an AI Manager reference price forces player listings to that value.

### Stockpile and replenishment gaps

The following quantities and policies remain OPEN:
- EM required to establish and maintain AWS connections and support stations.
- Portal ignition and operating consumption.
- Initial station stockpile targets and replenishment thresholds.
- Local field yield, finite available inventory, depletion, and harvesting rates.
- WTC coordination and allocation when multiple stations or consumers need EM.
- Procurement escalation when local harvesting and reserves are insufficient.
- Whether and how location-specific market history is selected for a system or settlement.

No EM-specific supply model, station consumption model, WTC replenishment implementation, or pricing algorithm is claimed to exist.
