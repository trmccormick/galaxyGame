# Institutions and Factions in the Wormhole Era

**Status:** Narrative context; governance details partly open  
**Last reconciled:** 2026-12-05

The wormhole storyline changes the balance among organizations that already operate in Sol and its colonies. The Snap creates a new need for coordination; it does not require every institution to be invented at the moment of crisis.

## Established organizations

### LDC — Lunar Development Corporation

LDC is the founding Development Corporation, sponsors other Development Corporations, and serves as the GCC mint. Its construction and infrastructure experience makes it an important participant in large projects. Its precise ownership and governance role in the future wormhole network remains subject to the active financial and institutional design.

### AstroLift and other logistics corporations

AstroLift, Zenith Orbital, and Vector Hauling are established logistics actors. Their capabilities include transportation, ship operations, and network logistics. The Snap disrupts existing inter-system routes and creates pressure to rebuild reliable transit.

AstroLift may seek commercial advantage from managed routes and transit services, while other organizations may favor open access, research, or independent capability. Specific political positions should emerge from the active faction and economic systems rather than being treated as immutable scripts.

### TerraGen

TerraGen has terraforming expertise before the wormhole crisis, built through Mars and Venus work. Its role is to coordinate or provide terraforming knowledge, resource identification, missions, and standards as expansion reaches new systems. It is not a substitute for the transport and wormhole-network institutions.

## Wormhole Transit Consortium (WTC)

The WTC is the institutional response to the Snap: a coalition for coordinating rescue, research, artificial-wormhole development, and inter-system logistics. It brings together relevant development and transportation capabilities that no single organization necessarily holds.

The WTC's broad narrative purpose is established, but its exact founding roster, ownership model, voting rules, dividends, route-pricing policy, and relationship to LDC or local system governments remain open unless confirmed elsewhere in the active wiki.

Older design material also explored distributing consortium profits or transit-fee dividends to members. Retain this as an **available design option**, not a rejected idea and not an approved requirement. It may be useful if the WTC's eventual commercial and ownership model calls for member returns, but it does not need a dedicated future-work task until that model is actually being defined.

The application contains a dormant `BaseOrganization#distribute_consortium_profits` method, but it is not evidence that WTC dividends are an established feature: the current revenue and cost methods return zero, no active caller was found in this review, and the method records transactions without transferring account balances. Do not expand or test it as a product requirement solely because the method exists. Revisit only if the WTC's financial model adopts member profit distribution.


## Eden's changed position

Eden is not simply a dependent colony waiting for Sol to restore the old relationship. During isolation, local settlements and institutions adapt under constrained conditions. Some may be self-sustaining; others may be fragmented, abandoned, or hostile to outside control. On reconnection, Sol encounters the accumulated consequences of those decisions.

Eden may have its own political expectations and bargaining power. Reconnection is therefore a social and economic event as well as an engineering achievement.

## Legacy concepts not adopted as fixed canon

Frozen storyline files describe detailed consortium membership, corporate voting, dividend structures, Brown Dwarf logistics hubs, fixed multi-wormhole governance, and scripted faction motives. These may be useful design ideas, but they are not automatically current decisions. Retain them as options until reconciled with active institutional, financial, and technical wiki pages.
