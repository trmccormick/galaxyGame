---
title: Player Inventory and Settlement Storage
category: Logistics
status: WORKING GAMEPLAY / ECONOMY INTENT
last_updated: 2026-12-28
---

# Player Inventory and Settlement Storage

> **Status — working intent (2026-12-28):** This page records a gameplay/economy abstraction for player ownership, settlement storage capacity, and docked craft. It is not a finished fluid simulation and is not a claim that the current inventory implementation already follows these rules.

## Player-owned inventory

- Players always own their inventory amounts.
- Docking a craft does not change the player's book inventory.
- On departure, a player may leave only with amounts they own. From the player's perspective, docking does not silently add to or remove from their inventory.

Player inventory ownership is distinct from the settlement's storage-capacity calculation and from goods left in settlement storage.

## Docked craft and settlement capacity

When a craft is docked, its storage capacity contributes to the settlement's capacity calculation for capacity checks, including AI Manager and base planning.

This is deliberately forgiving capacity math for gameplay and planning. It does **not** model fluid dynamics, require physical merging of propellant, or move craft contents into the player's inventory or wallet. A docked craft may therefore support more capacity for settlement planning than the player's visible inventory shows; that difference is intentional.

Capacity contribution is not an ownership transfer and does not, by itself, assert that goods have been physically transferred between the craft and the base.

### Idle craft fuel and pad loss

As working ledger-accounting intent, fuel held in a long-docked NPC craft (or another idle craft that is not expected to depart for a long time) may be transferred as a ledger move to another craft that is preparing to depart. This allows otherwise stranded propellant to support departure loads without treating docking as a silent merge into a player's personal inventory.

Craft sitting on the pad incur propellant loss over time, described at the gameplay level as boil-off or accounting loss. This creates an incentive to move idle fuel into a departing craft or into base (settlement) storage rather than leave it sitting on the pad indefinitely.

These are game-friendly inventory and ledger rules, not a fluid simulation. They do not specify a transfer interface, exact loss rates, timing thresholds, or implementation APIs.

## Base storage and market orders

- Players may leave goods in base (settlement) storage.
- Buy and sell orders consume settlement storage capacity and count in settlement capacity checks.

This records the capacity relationship as gameplay intent; it does not define order reservation, metering, or transfer mechanics.

## Presence and operations

Players generally stay at bases. Craft are mostly automated and carry out missions, logistics, and transfers.

This is the broad operating pattern, not a rule that players can never travel aboard craft or intervene in their operations.

## Implementation boundary

The ownership and capacity rules above are working game-economy intent. They are not a specification of exact attachment APIs, metering, or "arrived with" accounting. They also do not prescribe a finished fluid simulation or tank-merging model. Inventory, docking, storage, and market implementation details may be inspected separately against this intent; no implementation behavior is asserted here.
