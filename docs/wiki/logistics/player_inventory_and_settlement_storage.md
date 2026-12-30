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

## Settlement-wide markets and physical logistics — owner-confirmed intent (2026-12-29)

A settlement has **one shared market**, including an orbital settlement made up of multiple physically disconnected structures. The market is settlement-wide; it is not divided into separate structure-specific market sections or inventories. The game does not track every item separately at each facility or orbital structure.

This is a logical and economic abstraction, not a claim that goods are physically present everywhere at once:

- **Settlement market and inventory accounting** remain shared at settlement level.
- **Facilities and structures** contribute their relevant storage or operational capacity to settlement-level capacity checks. They are not separate item-by-item market inventories.
- **Physical movement** is handled by logistics appropriate to the environment. Surface logistics robots move goods locally between facilities and points of use. Orbital settlements can use the same general abstraction for local handling.
- **LTR-100 Logistics and Transfer Robots** are the candidate last-mile capability for moving cargo between spacecraft and the orbital structure where they dock, consistent with the existing blueprint's cargo-transfer and docking-assistance role.
- **Inter-structure orbital transport** is expected to use the Luna cargo-transport craft design. That craft is not yet designed, but its intended Luna cargo role uses hydrolox produced on Luna. The same craft can also move cargo between disconnected structures in an orbital settlement such as L1; regular Luna cargo traffic is expected to provide a practical transport network. This is reuse of the planned transport capability, not a separate L1-only shuttle design.

The settlement-wide market does not remove physical logistics or make every item instantly available at every structure. Transport and local handling represent movement without requiring a separate market inventory for each structure.

### Item location metadata — implementation boundary

An item's location may be useful metadata for identifying where goods are physically staged or expected to be collected, while keeping market ownership and accounting settlement-wide. The current Item model already has a metadata field and code paths that preserve and query metadata, so a location value may fit that existing mechanism. However, the current code inspected for this decision does not establish a canonical location metadata key or demonstrate that market orders, inventory availability, or transport operations consistently honor one. Treat location metadata as a possible implementation mechanism, not an already-verified supported location contract. The actual inventory/container/storage-unit associations remain distinct from an optional descriptive location value.

**Not specified here:** the exact metadata key/schema, how a location is selected or changed, transport scheduling and capacity, transfer timing, and how availability is presented to buyers. Those details require separate design and implementation review.
