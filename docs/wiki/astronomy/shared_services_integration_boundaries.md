# Astronomy Shared Services — Integration Boundaries

> **Code Alignment Status:** `PARTIALLY IMPLEMENTED — PROVIDER VALIDATION OPEN`  
> *Last Audited:* 2026-11-29  
> *Audit Summary:* Shared TAP transport and provider-specific clients now exist in code, with isolated RSpec unit specifications. The provider requests and response contracts have not yet been validated against live SIMBAD or NASA Exoplanet Archive endpoints, and neither consumer integration is established.

> **Wiki section:** Development · **Status:** current  
> **Created:** 2026-11-26  
> **Precedence:** This doc supplements `system_blueprints.md`. Owner-confirmed sections in that file take precedence.

## 1. Service Inventory

### Implemented in source; external behavior not yet validated

| Service | Class / File | Current status |
|---|---|---|
| Base TAP client | `Astronomy::BaseTapClient` (`galaxy_game/app/services/astronomy/base_tap_client.rb`) | Implemented. Shared HTTP GET/TAP transport and transport-failure classification; returns `Astronomy::Result`. |
| Result value object | `Astronomy::Result` (`galaxy_game/app/services/astronomy/result.rb`) | Implemented. Carries transport success/failure, status, raw body, error kind, and informal metadata. It is not a catalog provenance model. |
| SIMBAD client | `Astronomy::SimbadClient` (`galaxy_game/app/services/astronomy/simbad_client.rb`) | Implemented. Builds a targeted ADQL query and parses selected identity/astrometry fields. Live query and response compatibility unverified. |
| NASA Exoplanet Archive client | `Astronomy::NasaExoplanetArchiveClient` (`galaxy_game/app/services/astronomy/nasa_exoplanet_archive_client.rb`) | Implemented. Queries confirmed-planet data and composes informal planet/host metadata. Live query and response compatibility unverified. |

**Test posture:** RSpec unit specifications exist for the base client and both provider clients. The provider specs use injected/doubled base clients and fixture JSON; they exercise query construction and parsing logic without proving that the live providers accept the queries or return the assumed schema. This documentation review did not execute the specs or make live provider requests. Do not describe the clients as tested integrations.

**Not yet implemented:** provider-backed validation and consumer integration. More formal storage, provenance, cache/refresh, and matching policies can be considered when actual consumers need them; they are not prerequisites for basic dashboard integration.

### Intended consumers

| Consumer | Entry point | Role |
|---|---|---|
| StarSim | `galaxy_game/app/services/star_sim/system_generator_service.rb` | System generation and seed completion |
| Mapping / Galaxy View | `galaxy_game/app/services/lookup/star_system_lookup_service.rb` | Astronomical identity and position lookup |

## 2. Safe Now vs Must Wait

### Current implementation boundary

- The transport wrapper classifies the network and HTTP outcomes described below, and the provider clients preserve those outcomes when parsing successful responses.
- The existing code is an implementation starting point, not yet a validated enrichment dependency. Do not wire it into StarSim generation or mapping as trusted data until live requests, provider response formats, and failure cases have been checked.
- A successful TAP response with zero rows is a no-match for that query, not proof that an astronomical object or planet does not exist.
- A malformed or unexpected successful response must be distinguishable from a genuine zero-row result. The current provider parsers appear to map malformed JSON or missing `data` to the same empty/no-match metadata; this needs review before consumers rely on it.
- No elaborate provenance schema, cache design, or matching thresholds are required to validate the clients in isolation or to begin a focused integration. Retain enough source identity to distinguish catalog information from generated game data.

### Must wait (OPEN decisions)

| Item | Why it must wait |
|---|---|
| Real-system matching behavior | Use a sensible, reviewable match based on the fields available; more formal confidence thresholds can wait until experience shows they are needed. |
| Retained lookup data | Decide whether and how much to cache when a real consumer is integrated; no bulk catalog or elaborate refresh service is required. |
| Shared field shape | Normalize only the fields actually consumed by StarSim or the map/API; do not design a comprehensive astronomy schema in advance. |

## 2A. GalaxyGame API and dashboard boundary

The existing Python/JavaScript dashboard is a separate application written by the owner's friend and connects to EVE Online's API. GalaxyGame is reusing selected JavaScript and interaction patterns from that application; it is not importing EVE Online's game model or treating the dashboard as a complete solution.

- GalaxyGame's models and game rules remain authoritative.
- The GalaxyGame API translates existing game data into payloads that the reusable JavaScript can consume.
- The JavaScript may be changed or extended when its current assumptions or capabilities do not fit GalaxyGame's Galaxy View, System View, or Wormhole Network.
- The API should adapt the data for the UI; the underlying game data should not be reshaped merely to imitate the source application's API.
- Inspect the actual JavaScript inputs before defining endpoints or adding model fields. Reuse what works and implement only the missing behavior GalaxyGame needs.

This is an adapter/integration boundary, not a requirement to preserve EVE-specific schemas or build a generalized mapping framework.

## 3. Failure Semantics

| Scenario | Behavior |
|---|---|
| Timeout (open/read timeout) | `Result.failure(error_kind: :timeout)`; generation continues. |
| Unavailable (connection refused, DNS, TLS, socket errors, HTTP 5xx) | `Result.failure(error_kind: :unavailable)`; generation continues. |
| Unsuccessful (3xx, 4xx including 429) | `Result.failure(error_kind: :unsuccessful)` with status preserved; generation continues. |
| Empty result set from a provider means unknown, not absence | Consumers must treat an empty body or no-match response as "no data found," not "the object does not exist." |
| Programmer errors (bad base_url, bad path) | `ArgumentError` raised — these are developer bugs, not runtime failures. |

## 4. Observed vs Generated Separation

- **Intended observed values** come from SIMBAD or NASA Exoplanet Archive via the shared TAP client and should retain source identifiers, provenance, and measurement context. The current clients expose informal result metadata; a durable observation/provenance record is not implemented.
- **Generated values** come from StarSim's procedural generation path (`system_generator_service.rb`) and represent simulated content.
- Observed values must remain distinguishable from generated ones; precedence between them is OPEN. Consumers must not conflate the two categories or silently overwrite one with the other.

## 5. Current integration gaps to validate

- The clients are not referenced by the inspected StarSim generation or system-lookup consumer paths; their intended consumers remain future integration points.
- The SIMBAD query selects `mainid`, `alias`, and other columns, while the parser also attempts to read an `identifier` column. Confirm the provider's actual TAP response column names and whether the query needs to select a matching identifier field.
- Confirm that every selected SIMBAD field and the assumed JSON response structure are valid for the current TAP endpoint. In particular, validate coordinate frame/epoch semantics rather than treating hard-coded metadata as authoritative without checking provider definitions.
- The SIMBAD query currently requests RA/Dec and proper-motion-related values. Confirm what those values mean and whether they are sufficient for the immediate map use. Additional distance/parallax or transformations are only needed if a selected feature requires that level of spatial placement.
- The NASA client returns selected host/planet parameters, but the completeness, units, uncertainties, aliases/host-name matching, and table semantics need validation against current archive responses.
- A provider timeout, HTTP error, malformed response, successful empty result, and a genuine matching result must remain distinguishable to callers.

## 6. Non-goals

The following are explicitly out of scope for this doc and for any integration work that follows:

- Bulk ingestion pipelines (targeted lookups only)
- Per-consumer provider clients (all providers share `BaseTapClient`)
- Coupling to StarSim SPEC drafts
- Defining a comprehensive provenance schema before a concrete consumer needs it
- Defining an elaborate cache / mirror / refresh service before targeted lookups require it
- Setting matching thresholds in this document (they remain open)
- Rewriting owner-confirmed sections of `system_blueprints.md`

## 7. Pointers to OPEN Items in system_blueprints.md

| OPEN item | Location in system_blueprints.md |
|---|---|
| Seed completion versus generation from scratch; real-star matching | Section "Seed completion versus generation from scratch; real-star matching" (line ~60) — covers matching criteria and confidence thresholds. |
| Service endpoints, mirror/fallback policy, query set, refresh cadence, cache/storage design, normalization schema | Section "Main-game astronomical data integrations: SIMBAD and NASA Exoplanet Archive" (line ~97) — covers provider integration scope and remaining OPEN details. |
| When new systems are generated; active vs archived system population | Sections "Active-system lifecycle, archival, and reactivation" (line ~146) and "On-demand frontier generation and a bounded active universe" (line ~157). |
| Current data organization separating observed from generated | Section "Current data organization — observed, not finalized" (line ~195). |
| Galaxy-wide playable scale and system count | Section "Galaxy-wide playable scale and system count" (line ~209). |

---

*See also: [System Blueprints](./system_blueprints.md)*


## Potential managed package boundary — open investigation

A managed shared astronomy/planetary-science package may be useful if StarSim and survey operations demonstrably share stable scientific/domain code. This is not an approved extraction or a requirement to create a gem/separate repository. First inventory completed clients, their real callers/tests, and current StarSim code after its in-progress work settles. Compare an internal shared library, an in-repository package, and a separately versioned package; choose the least complex arrangement that provides genuine reuse.

Provider clients remain newly implemented and incompletely validated. Isolated specs do not establish live-provider query/response compatibility or consumer integration. Preserve the current shared-service contracts and validate them before relying on provider data. Do not duplicate TAP transport or create a second provider-client framework.
