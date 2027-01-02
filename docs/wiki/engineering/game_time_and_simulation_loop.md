---
title: Game Time and Simulation Loop
category: Engineering
status: DIRECTION — coordinated processing details and implementation remain under review; pre-player/Admin boundary owner-confirmed
last_updated: '2027-01-01'
---

# Game Time and Simulation Loop

> **Code Alignment Status:** `DESIGN INTENT`  
> *Last Audited:* 2026-11-10  
> *Audit Summary:* Not yet verified against code. Only points marked ESTABLISHED INTENT were stated by the owner.

> **Page status:** `DIRECTION` — this page records a proposed intended flow for review. It is not an implementation specification and does not declare the current loop correct.

The game clock is a shared foundation for simulation systems. Construction, production, resource consumption, craft travel, AI Manager activity, communications, and other time-dependent behavior need to agree on the same game-time progression.

**OWNER-CONFIRMED INTERFACE BOUNDARY — 2026-11-28:** Pre-player simulation controls are part of the in-application Admin UI, not ordinary Player UI and not merely external developer tools. Admin needs supported controls to supervise and tune pre-player buildout; RSpec and Rake experiments remain developer-side tools. The Admin UI must invoke the authoritative coordinated simulation path rather than implement a second clock or simulation engine. Database snapshot/backup and branch operations remain developer-side unless a separate Admin product workflow is approved. See [Admin Dashboard and AI Manager](../ui/03_admin_and_ai_manager.md).

GalaxyGame has two distinct time-progression regimes associated with the **Snap** event:

- **Pre-Snap universe buildout:** Before the Snap, the simulation can be accelerated, paused, and deliberately advanced to test systems and build out the early-game universe. This is an operator/development regime for preparing and validating the AI-managed universe; it is not the player-facing pacing model.
- **Post-Snap shared universe:** Following the Snap, the universe runs on one shared, centrally determined simulation rate. This remains true when players eventually enter and begin playing. Players do not control simulation speed, pause the universe, or manually jump the calendar.

The Snap is an event, not a scheduled development milestone or a planned switch that operators trigger when the universe is ready. The time-progression distinction is associated with what follows that event, but the event itself must not be described as a planned transition. Player access is a separate later event: after the Snap, Sol corporations and the AI Manager pursue wormhole research more aggressively; the Wormhole Consortium develops artificial wormhole technology to reconnect Sol with Eden's already-established settlements, then miniaturizes that technology into intra-system portals. Players enter only after the artificial Sol–Eden connection and the required wormhole/portal infrastructure are established. Neither the research nor the later opening is the Snap itself, and player entry does not define the time-progression boundary.

Both regimes must preserve a coherent authoritative game-time timeline and coordinated subsystem processing. Pre-Snap acceleration controls must not be confused with player-facing speed controls. This distinction does not by itself settle whether offline wall-clock time counts. Whether offline progression should be applied remains OPEN. Real elapsed time is an input to active simulation, while the game clock remains the shared timeline. Game-time rate and processing cadence must be tunable independently.

### Admin-configurable simulation pace — owner direction (2026-12-28)

The simulation pace must be configurable by an administrator. A faster pace is expected to be available for testing and pre-player universe buildout. This is an Admin/operator capability, not a Player control. Players do not control the shared simulation speed, pause the universe, or manually advance its calendar.

---

## DIRECTION — proposed intended flow

### One authoritative game clock

- There should be one authoritative source of the current game time and one coordinated advancement path.
- Wall-clock elapsed time may be used to calculate how much game time has passed while the game is running. Wall-clock time is not itself the game timeline.
- Fractional game time must be retained. The clock must not discard elapsed time simply because a complete game day has not passed.
- In the pre-Snap buildout regime, pausing stops game-time advancement; resuming establishes a fresh timing baseline so paused wall-clock time is not counted. This pause behavior is an operator/buildout control, not a normal player-pacing control.
- Any change to the universe-wide simulation rate must first account for elapsed time at the previous rate, then apply the new rate from that point forward. The rate is shared across the universe; individual players cannot change it. The authority and operational policy for changing that global rate remain to be confirmed.
- Explicit manual time jumps are pre-player buildout tools only. A jump must advance the coordinated simulation, not merely change the displayed calendar or stored clock.
- Reading the current game time must be read-only. A page load, API poll, or UI refresh must not advance the clock or trigger simulation side effects.

### Coordinated simulation advancement

1. The clock determines the elapsed game-time interval since the last successful advancement, or receives an explicit buildout time-jump request.
2. A coordinated simulation runner processes that interval for the systems that need to advance.
3. Each participating system receives a consistent game-time interval and processes it at an appropriate resolution. A system may process continuously, by fractional interval, by hour, by day, or at scheduled event boundaries as its mechanics require.
4. The clock records the successfully processed game-time position so work is neither silently lost nor applied twice.
5. During active simulation, the runner remains scheduled or otherwise available even when the elapsed interval is less than one full game day. It can remain idle while the pre-player buildout is paused.
6. Advancement must be protected against overlapping workers or requests processing the same interval concurrently. A manual buildout jump must use the same coordinated processing path and protections.

This describes behavior, not a required Rails class, job framework, database schema, or scheduling implementation. Those choices should follow code inspection and testing.

### StarSim celestial-position processing

StarSim's future orbital-position updates are one of the systems coordinated by the shared game clock:

- A background job/process should calculate celestial position changes using the game-time interval that has elapsed since the previous successful update.
- The intended scheduling direction is to perform this work when background processing capacity is available, including idle time. Processing cadence is independent of the rate at which game time advances.
- A worker may batch or skip intermediate calculations when appropriate, but the resulting positions must correspond to the current authoritative game time. Time jumps and delayed workers must be accounted for.
- The job updates active `SpatialLocation` values; it does not rewrite the original StarSim generation seed.
- UI polling and rendering must remain read-only with respect to the game clock and orbital state.

The job framework, cadence, batching strategy, and required orbital fidelity remain OPEN implementation decisions. See [StarSim architecture](../design/starsim_and_protection_classes.md) for the celestial-motion and spatial-position intent.

### Keep game-time rate separate from processing cadence

The game-time speed determines how quickly simulated time advances relative to real elapsed time. The processing cadence determines how often the application checks for and processes accumulated work.

These are related but not interchangeable:
- A frequent lightweight check can keep the simulation responsive without forcing large game-time jumps.
- A slower or batched subsystem can still process the correct accumulated interval.
- The game should not need to wait for a whole simulated day before the clock or every subsystem can make progress.
- The universe-wide rate should be tuned through gameplay testing, not inferred from the current code values.

### Shared timing for gameplay and communications

All time-dependent systems should use the same authoritative game-time basis.

For communications, for example, the game calculates command-arrival and response-arrival ETAs in game time. During player gameplay, the shared universe-wide simulation rate determines how quickly the remaining game-time interval elapses in real time. Players see the route and expected arrival times, not the internal clock or scheduling machinery, and have no speed or pause control.

The same principle applies to construction completion, craft transit, resource production/consumption, scheduled events, and AI Manager activity.

---

## OPEN — decisions and tuning

- What post-Snap universe-wide game-time rate provides the right balance of meaningful delay and player responsiveness, and who/what is authorized to change it?
- What pre-Snap acceleration settings and operator controls are appropriate for testing and building out the early-game universe?
- Should the simulation advance while the application/server is offline, or should offline time be excluded? This must be explicit rather than an accidental consequence of timestamp handling.
- What is the minimum useful processing interval for each subsystem, and which systems need event-boundary processing rather than periodic ticks?
- How should a delayed or failed worker recover unprocessed elapsed time without duplicate side effects?
- What concurrency/locking approach guarantees only one authoritative advancement of a given interval?
- Which calendar convention is canonical for game time (the current code uses 365-day years)?
- What are the exact Admin permissions and safeguards for pre-player manual time jumps, including scheduled events, subsystem processing, and pending deliveries? The Admin UI is the intended application surface; exact authorization, confirmation, progress reporting, and recovery behavior remain OPEN. Manual jumps are not a Player control.
- Are there multiple independent game sessions in scope, or is the current single global GameState a temporary prototype assumption?

No numeric speed curve or processing interval is established by this page.

### Draft simulation-rate configuration and normal-play pace — owner direction (2027-01-01)

- **PROPOSED — configurable rate value:** Instead of choosing from five fixed speed settings, an administrator could set the number of real-world seconds per game day as a numeric value. This is a proposal for testing and review, not an approved configuration contract.
- **DRAFT INTENT — normal-play rate (owner, 2027-01-01):** One real-world day corresponds to one game week during normal play. This is the intended player-era pace, approximately 3.43 real-world hours per game day, but remains draft and subject to tuning. Testing and pre-Snap universe buildout may run faster; those accelerated regimes do not change the intended normal-play ratio.
- **Current code limitation:** The currently documented slowest code setting is 300 real-world seconds per game day. The code therefore cannot currently represent the proposed 12,343-second game day using its existing five fixed settings.

The post-Snap shared-universe rate remains OPEN. Offline progression also remains OPEN. Neither proposal changes the rule that players do not control simulation speed.

---

## Historical documentation and extracted intent

The older documentation was reviewed alongside the current code. These documents are frozen references, not competing implementation specifications; where they conflict with current owner direction or code, the conflict is recorded for review rather than silently adopted.

### Durable design direction found

- `docs/agent/tasks/TASK_OVERVIEW.md` describes a planning-complete discussion of time acceleration and game pacing for a real-time strategy game. Its stated questions include the real-time meaning of a game day, balancing progress speed with player agency, and time scales for contracts, construction, and events. The tracker also characterizes the game as continuous rather than turn-based, with concurrent AI behavior, information management, attention management, and notifications as implications.
- `docs/developer/ui_enhancements.md` describes five speed levels (1x–5x), pause controls, explicit time jumps (+1 day through +1 year), and a 30fps animation loop. It also describes data polling while the simulation is running. These older notes document prototype controls but do not reliably assign them to the correct lifecycle phase; owner clarification establishes pause and time jumps as pre-player buildout tools, while player gameplay occurs in a shared universe with no player-controlled speed. The animation/polling details support separating display/render cadence from simulation/game-time advancement.
- `docs/developer/TERRAFORMING_SIMULATION.md` describes terraforming as gradual, time-based progression over months and years, requiring sustained resource investment. This reinforces that subsystems must receive coherent elapsed game-time intervals rather than merely updating a display clock.
- `docs/developer/UI_IMPLEMENTATION.md` contains an earlier browser-side `requestAnimationFrame` controller and example speed choices of 1x/10x/100x/1000x. Those are historical prototype examples, not a confirmed current balance specification or backend architecture.
- The referenced `time_speed_mechanics_discussion.md` and `realtime_vs_turnbased_differences.md` are named in the old task tracker as planning references, and the time-mechanics task is marked `PLANNING COMPLETE`. The referenced source documents were not present at the paths checked in the current repository tree, so their detailed conclusions could not be verified. Do not infer that their open questions were resolved merely from the tracker label.

### Synthesis and boundaries

The durable direction is two time-progression regimes associated with the Snap event: pre-Snap acceleration/pause/time-jump controls for testing and building out the early universe, followed by a post-Snap shared simulation rate. The Snap is an event, not a planned or scheduled switch. Player access occurs separately, later, when artificial wormhole technology opens the rift to Eden; that opening is not the Snap and does not define the time-regime boundary. Players do not control the shared post-Snap rate or pause/jump the universe. This is not the same as requiring offline progression. The old documentation does not settle whether elapsed wall-clock time while the game/server is offline should be applied on return.

The old UI examples also mix client-side clock advancement, rendering cadence, server polling, and persistence. They are useful evidence of historical intent and prototype evolution, but they must not be treated as a current design contract. The current code needs to establish one authoritative game-time progression and ensure visual polling cannot independently consume elapsed time that simulation systems have not processed.

The exact universe-wide rate, its tuning, who may change it during operation, player-facing pacing of delays, and offline progression remain OPEN. The current five backend speed values are code facts only, not approved balance targets. The phase distinction for pause and manual time jumps, and the absence of player speed controls in a shared universe, are owner-confirmed intent (2026-11-09), not open design questions.

---

## ESTABLISHED INTENT — Pre-Snap buildout vs post-Snap shared universe (owner, 2026-11-14)

- **Pre-Snap buildout:** The universe can be accelerated, paused, and deliberately advanced to test systems and build out the early-game universe before the Snap. These controls support development, simulation testing, and preparation of the AI-managed starting universe.
- **The Snap:** The Snap is an event, not a planned or scheduled milestone or an operator-controlled switch. Do not imply the universe is deliberately snapped when pre-buildout is complete.
- **Post-Snap shared universe:** Following the Snap, the simulation proceeds at one shared, centrally determined rate. This remains true when players eventually enter; player entry does not create a new time regime or grant players individual speed, pause, or calendar-jump controls.
- **Player access is separate:** Following the Snap, accelerated wormhole research leads to an artificial Sol–Eden connection to the already-established settlements; the technology is then miniaturized into intra-system portals. Players enter only after the artificial connection and required network/portal infrastructure are established. This later technology and access sequence is distinct from the Snap and does not define the time-progression regimes.
- **Shared simulation:** Both regimes use a coherent authoritative game-time basis and coordinated subsystem processing. A pre-Snap acceleration or time jump must process the world consistently; it must not simply alter the displayed date or stored clock.
- **Communications and other ETAs:** Remain expressed in game time. In the post-Snap shared universe, the common simulation rate determines how quickly those intervals elapse in real time.

This clarification supersedes older UI/task wording that appears to give individual players speed, pause, or manual time-jump controls, and supersedes the earlier shorthand that treated the Snap as a planned transition. It does not settle offline progression, final pre-Snap acceleration settings, post-Snap rate tuning, or processing cadence.

---

## VERIFIED AGAINST CODE — snapshot reviewed 2026-11-09

**Scope:** Static source inspection of the current `galaxyGame` default-branch snapshot (code references at commit `fbf7b72`). No code was changed and no runtime test was executed as part of this documentation pass.

- `GameState` stores year, fractional day, running state, speed, and `last_updated_at`. Its current speed mapping is 300, 120, 60, 30, and 10 real seconds per game day for speed values 1 through 5. These are current code values, **not approved target balance values**.
- `GameState#update_time!` calculates fractional elapsed game days, advances the stored clock, and resets `last_updated_at`.
- `GameSimulationJob` calculates elapsed time but converts it to whole game days with `.to_i`. It returns before scheduling its next run when no whole day is available. It also returns when the game is paused, before scheduling another run.
- The initializer schedules one initial `GameSimulationJob` run after startup. The job schedules its next run only after it processes at least one whole day. This makes continued scheduling dependent on the job reaching that point.
- `Game#advance_by_days` processes settlements, manufacturing jobs, and free deployed craft, then persists the new game time. Its current caller supplies whole days from `GameSimulationJob`.
- `GameController#index`, `#get_time`, and `#state` call `update_time!` when running. These request paths can move the stored clock and reset its timestamp without running the corresponding `Game` subsystem processing.
- `game/index.html.erb` currently renders a simulation start/pause control and a time-jump action; the game-interface JavaScript also binds pause/run, speed, and +1/+7/+30/+90/+365-day jump controls. Static inspection does not establish whether this screen is intended only for pre-player buildout or is currently exposed in the player experience. This is a key intent/UI-gating question for review.
- `set_speed` changes the speed value without first settling elapsed time at the old speed. `toggle_running!` sets a new timestamp when starting, but does not first settle elapsed time when stopping.
- A separate `GameSimulation` service also exists. It advances the clock and calls celestial-body simulation, while the current background job calls `Game`. Its intended status and callers need to be established before either path is changed or removed.

These observations indicate a mismatch between clock updates and simulation processing, fractional-time handling, and background-job continuation. They are findings for review, not a proposed patch.

---

---

## FOCUSED SOURCE RECHECK — 2027-01-01

**Source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. Static source/configuration review only; no application boot, Sidekiq process, database, test, or simulation job was run.

- `GameSimulationJob` declares queue `:simulation`. The checked-in `galaxy_game/config/sidekiq.yml` subscribes to `critical`, `default`, and `low`, not `simulation`. Both checked-in development and production Compose worker commands invoke Sidekiq with that config and add no explicit `simulation` queue argument. Actual deployed worker arguments remain unverified.
- `galaxy_game/config/initializers/game_background.rb` enqueues one `GameSimulationJob` after initialization outside test/console. The job returns without rescheduling when the game is paused or when fewer than one whole game day has accumulated; it schedules the next run only after successful processing. This conflicts with the intended always-available lightweight check while active and with preserving fractional elapsed time.
- `GameState#update_time!` retains fractional elapsed days and resets `last_updated_at`. `GameController#index`, `#get_time`, and `#state` call it when running, so request reads can advance/persist the clock without invoking the coordinated subsystem processing path. `set_speed` changes the speed directly without settling elapsed time at the prior rate; `toggle_running!` resets the baseline on resume but not when pausing. `jump_time` directly edits the stored calendar and does not call the coordinated simulation runner.
- Two files define the same top-level `Game` constant: `app/models/game.rb` and `app/services/game_service.rb`. The latter file is included in the application's explicit service autoload/eager-load paths, but its filename convention implies `GameService` while it defines `Game`. `GameSimulationJob` calls `Game.new(game_state: ...)`. Static source alone does not establish the loaded class or successful production boot/eager-load behavior; resolve this in the bounded TerraSim runtime-entrypoint review without assuming either definition is authoritative.
- The model-path `Game#advance_by_days` calls `GameState#update_time!` and processes settlements, units, and planets. The service-path definition processes settlements, manufacturing jobs, and free crafts, persists its own elapsed-time calculation, and defines but does not call `process_planets`. The separate `GameSimulation` class advances time and invokes celestial-body simulation. These are distinct code paths; actual runtime reachability and ownership remain unverified.
- `config/schedule.rb` contains daily housekeeping while its wormhole job entries are commented out. `config/sidekiq_scheduler.yml` contains only the `MineGccJob` cron entry. The job directory also contains `TerraSimJob` and `IdleTerraSimJob`; their normal production callers and TerraSim elapsed-time semantics belong to the separate TerraSim runtime-entrypoint review.
- Focused specs exist for `GameState`, both `Game` paths, `GameSimulation`, and `GameController`; the current `spec/jobs` listing contains no `GameSimulationJob` spec. These isolated specs do not establish worker startup, queue consumption, class resolution, recurring scheduling, or end-to-end coordinated advancement.

**Review boundary:** These findings identify source/configuration mismatches, not deployed runtime behavior or a selected fix. Keep clock authority, scheduling/cadence, worker queues, class resolution, and subsystem ownership as separate questions. Do not select numeric rates, offline progression, a new scheduler, or a replacement simulation architecture from this inspection.

## Related Pages

| Page | Relationship |
|------|--------------|
| [Interstellar Communications](interstellar_communications.md) | Command and response ETAs use the shared game-time basis |
| [AI Manager](../services/ai_manager.md) | Autonomous operations and scheduled decisions depend on simulation advancement |
| [Logistics and hauling](../logistics/logistics_and_hauling.md) | Transport and delivery progress depend on game time |
| [StarSim architecture](../design/starsim_and_protection_classes.md) | Celestial positions advance from elapsed game time and update authoritative SpatialLocation state |
