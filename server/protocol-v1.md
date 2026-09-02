# Infinite Card Protocol v1

This protocol is enabled by `Infinite_Card_Official_Server-<version>.jar`.
The public `Infinite_Card-<version>.jar` remains the client and local/LAN
implementation; the extension is required for `OFFICIAL` authority mode.

This document describes the protocol boundary currently implemented by the
Fabric mod. It is a server-authority foundation, not a replacement for the
future account/database service.

## Handshake

The client sends `infinite_card:official_hello` after joining:

1. protocol major (`VarInt`)
2. card data version (bounded string)
3. ruleset version (bounded string)

The server replies on `infinite_card:official_welcome`. Official mode only
accepts an exact protocol, ruleset, and card-data match. Gameplay packets from
an unnegotiated client are ignored or rejected.

## Official PVE action envelope

Official PVE mutations use `infinite_card:official_run_action`:

1. action type (`START`, `CHOOSE`, or `ABANDON`)
2. client-generated request ID
3. run ID for `CHOOSE` and `ABANDON`
4. expected run revision
5. node ID for `CHOOSE`

The actor UUID is taken from the authenticated Minecraft connection. The
server validates the request ID, run ID, revision, action order, and mode
before changing state. Replayed and stale requests are rejected.

The server publishes the current run ID and revision on
`infinite_card:official_run_meta`. Run seeds remain server-side in official
mode and are not included in the normal run synchronization payload.

## Compatibility modes

`LOCAL` and `LAN` continue to use the existing legacy PVE packet shape. They
are intended for local worlds and development compatibility, not for official
progression. `OFFICIAL` rejects legacy PVE mutation packets.

## Persistence boundary

Run IDs and revisions are currently persisted in the existing world
`PersistentState` NBT. The official account ledger, transactional database,
durable request-response outbox, and restartable PvP match repository are
planned next and are not yet present in this mod.
