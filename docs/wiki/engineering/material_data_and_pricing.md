# Material Data and Reference Pricing

> **Code Alignment Status:** `DESIGN INTENT`
> *Last Updated:* 2026-12-05
> *Page Role:* Canonical conventions for material records, provenance, and reference-price estimates. This page does not claim that current material JSON has been audited or corrected.

## Scope

This page governs the design and review of material definitions and their reference-price metadata. It complements [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md), which owns equipment blueprints, operational data, bills of materials, and manufacturing/build conventions.

A material definition describes the material and its relevant physical, chemical, handling, and economic properties. A material's reference price is not automatically the price at which a player or settlement buys it in a particular market.

## Material template direction — ESTABLISHED INTENT (2026-12-05)

The planned material template v1.7 expands the v1.6 structure. Preserve v1.6 as the prior template; do not silently overwrite or relabel it. The v1.7 review should retain applicable existing fields and provide for the material properties needed by the simulation, including:

- physical properties and material identity;
- phase-transition data;
- relevant thermodynamic properties;
- hazards and handling/safety information;
- storage requirements and compatibility;
- reference-price provenance through `price_year` and `price_source`.

The exact schema must be checked against the template supplied for the data review. This page records the intended field coverage; it is not a substitute for the actual template or permission to invent additional fields.

## Reference-price methodology — ESTABLISHED INTENT (2026-12-05)

Use a defensible evidence hierarchy when estimating a material's baseline reference cost:

1. **Real-world or catalog price:** Use a traceable price for the material or a defensible equivalent when one exists. Record its source and price year.
2. **Blueprint BOM/material-cost rollup:** When a direct material price is unavailable, derive a reference estimate from the material costs represented in relevant manufacturing BOMs, where those BOMs are sufficiently complete and mass-consistent.
3. **Mass plus transport-cost fallback:** If neither a direct price nor a defensible BOM rollup is available, estimate a baseline cost from material mass and a defensible transport-cost basis. A material that is free to extract is not free to move.

Use **2024 as the baseline price year** for researched real-world/catalog prices where possible. If a reliable 2024 value cannot be established, preserve the actual source year and explain the limitation rather than manufacturing a normalized value.

Populate `price_year` and `price_source` only where supported. Unsupported values remain blank or explicitly unresolved. A source must be identifiable and sufficiently specific to reproduce or assess the estimate.

## BOM and mass consistency

A BOM-based material estimate is only as reliable as its underlying quantities. Blueprint BOM quantities and the declared mass of the finished item must be reconciled before using the BOM as a pricing basis.

A reported example in the current review has a solar-panel blueprint declaring 500 kg while its listed materials total only 100 kg. This is a discrepancy to verify against the actual source record, not an approved ratio or a pattern to copy. Record unresolved mass differences and do not silently scale or invent missing material quantities.

## Material reference price versus market price

Keep these concepts distinct:

- **Material reference price:** A sourced or estimated baseline value attached to a material definition for costing and estimation.
- **Manufacturing cost:** A cost derived from the materials, labor/operations, power, equipment, and other inputs required by a blueprint or process.
- **Transport cost:** The cost of moving the material or product to a destination.
- **Market/EAP price:** The location- and market-dependent valuation or procurement price governed by [Markets, EAP & GCC/USD Peg](../markets/markets_eap_and_peg.md) and the related market/logistics specifications.

Do not treat a material's reference price as a fixed destination-market price, and do not duplicate or override the market/EAP methodology here.

## Review status and provenance

A structural cleanup of the material directory was reported during the December 2026 data review: duplicate material IDs and duplicate/null-ID records were removed, gas folders were reorganized around material identity at selected reference conditions, and the directory count was reduced from 212 to 156. That was a structural cleanup only. It does **not** establish that the remaining material definitions, classifications, physical properties, prices, or completeness have been verified.

Nitrogen, aluminum, and basalt were used as research/pilot examples during the earlier review. Their discussion does not authorize unreviewed changes to material JSON or establish those records as approved exemplars.

During review, distinguish:
- **VERIFIED:** checked against the actual current file, template, source, and relevant consuming code where applicable;
- **REPORTED:** described in a prior review but not independently checked against the current working copy;
- **PROPOSED:** a recommended value or change awaiting owner review;
- **OPEN:** evidence or a design decision is missing.

## Cross-references

- [Unit & Manufacturing Blueprints](unit_and_manufacturing_blueprints.md) — equipment data, BOMs, inventory, manufacturing, and build conventions.
- [ISRU Fabrication Chain](../technical/isru_fabrication_chain.md) — material processing and production chains.
- [Markets, EAP & GCC/USD Peg](../markets/markets_eap_and_peg.md) — market and destination-price authority.
- [Financial Engine](../logistics/financial_engine.md) — financial and currency context.
