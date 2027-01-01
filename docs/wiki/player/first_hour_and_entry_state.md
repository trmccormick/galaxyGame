# First Hour and Entry State

> **Related:** [Gameplay Principles](../design/gameplay_principles.md) — GalaxyGame identity and high-level design direction.

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-14  
> *Audit Summary:* Player-arrival prerequisites updated from owner-confirmed wormhole technology lineage. This remains design intent and has not been verified against runtime player-entry code.

This page distills the 2026-11-04 owner and Gemini brainstorm into what a new player meets at the start. The goal is to improve the setup for players entering the game.

---

## ESTABLISHED INTENT (owner, 2026-11-14; earlier entry-state details retained where consistent)

### When players arrive
- Players enter after Eden has been reconnected through the artificial Sol–Eden connection and the required inter-system/portal infrastructure is established for use. This is later than the Snap and the beginning of post-Snap research. The sequence is established; the exact delay and the state of Eden at player entry remain emergent/open.
- The first players pick a location that is **active**. They do not start at the unknown old Eden stations.
- At entry, Sol is active. Eden has been reconnected, but its post-isolation condition is not predetermined; incoming players encounter whatever state actually emerged. System B is empty (owner, 2026-11-05).
- Eden's condition at the disconnect is **emergent**, not pre-scripted. See [Eden Disconnect and Emergent History](eden_disconnect_and_emergent_history.md).

### Where a player starts
- The AI Manager, working through NPC corporations, runs the foothold bases and stations that let players travel the universe. A new player starts at one of them and gets basic equipment that depends on where they land: Luna, Mars or a space station.
- Starting on a station gives access to space-based work such as harvesting atmospherics, logistics runs and exploration. Starting on the surface gives surface work.
- The starts aren't exclusive. A player can use portals for rapid movement between bases equipped with portal endpoints; not every base is assumed to have a portal.

### What the game is about
- Surface play includes exploring, mining, and building and managing settlements. Station play is a distinct operational context within the same game. Neither is about combat. Gameplay includes managing and coordinating automated harvesters, surface assets, and logistics craft.
- A player on a base has a **dashboard** to manage assets such as robotic harvesters and deployed ships, and to track things and their market listings.

### Distance and time
- Because the game spans several systems, it includes **data lag**. See [Interstellar Communications](../engineering/interstellar_communications.md).
- Getting somewhere takes time. Even portals take time between settlements in one system, and the next system takes longer. The owner compared it to airline travel, where a direct route isn't always available and layovers happen. This pushes a player to decide where to base their operations.
- Portals are built in pairs and carry low mass only. See [Portals and AWS](../technical/portals_and_aws.md).

### Early bases
- The first outposts are basic, and the first settlements would be in lava tubes. See [Settlement Progression and Footholds](settlement_progression_and_footholds.md).

### Economy at entry
- Local trade on Luna starts at 80% EAP for the AI Manager's buy price and 90% EAP for its sell price. The AI Manager doesn't compete with players. If players beat the import price or fill its buy orders, it stops its own harvesting and imports. See [AI Manager Economic Loops](../logistics/ai_manager_economic_loops.md).
- When a base starts up there may be no players. The base runs by itself, so a player enters whatever state it has reached.

---

## DIRECTION — candidate first local activity loop

The older Sol buildout reference describes a possible first-player learning loop at an open Development Corporation foothold:

1. Receive basic equipment appropriate to the chosen location and its available services.
2. Harvest a locally available resource.
3. Process the harvested material using local facilities.
4. Manufacture a basic item or product.
5. Use the result to improve equipment or sell it through the local market.
6. Expand into broader hauling, contracts, logistics, and other available activities as the location and shared universe develop.

This is a candidate onboarding progression, not a locked tutorial script. Exact starter equipment, recipes, facility availability, and progression gates remain OPEN. A player's starting location does not imply responsibility for founding Sol, operating the NPC backbone, or directly controlling AI Manager terraforming programs.

## DIRECTION (not decided)

- **Sol is not expected to settle System B until it has a handle on the wormholes** (owner's assumption, 2026-11-05). Apart from a few scouts, Sol studies them. Whether the AI Manager sends scouts, and what the study produces, is OPEN.
- A basic dashboard-first UI (tables, status cards) before richer visual views of base building. Gemini suggested this phasing. The owner said the UI is still being worked out with ChatGPT.

---

## OPEN

| Question | Notes |
|----------|-------|
| Exactly what equipment does a new player get at each start (Luna, Mars, station)? | |
| Which locations count as "active" at entry? | |
| What does the first hour look like on the dashboard? | Waiting on the UI work. |
| How does a player first choose a start? | |
