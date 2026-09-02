# Infinite Card Official Server

`server/server-1.20.1.jar` is Fabric Installer 1.1.1's combined installer and server launcher, not a replacement game-server core. Infinite Card's authoritative gameplay runs as Fabric Mods on that Fabric Dedicated Server.

Official combat allocation is intentionally disabled by default. The current
public battle renderers still construct and restore blocks at their allocated
coordinates, while durable template reset and slot recovery are not complete.
Do not enable it until a dedicated `combat` world, reviewed templates, persistent
slot recovery, and restart handling have all been deployed.

## Install

1. Run `install-server.ps1` from this directory. It invokes Fabric's installer CLI with this directory as its working directory and keeps downloaded files out of the project root. Minecraft 1.20.1 should run on Java 17; the scripts prefer `C:\Program Files\Java\jdk-17\bin\java.exe`, or accept `-Java <path>` / `INFINITE_CARD_JAVA`.
2. The bundled `server-1.20.1.jar` is both the Fabric installer and launcher. Put the public `Infinite_Card-<version>.jar`, private `Infinite_Card_Official_Server-<version>.jar`, and Fabric API in `mods/`.
3. Accept the EULA only after reviewing the server deployment policy, then set `online-mode=true` for official operation.
4. Copy `config/infinite_card/server.json` from the first startup into deployment configuration and set `mode` to `OFFICIAL`.

The official mode keeps Run seeds server-side, requires authenticated Minecraft UUIDs, keeps Expedition and Siege disabled, and uses protocol major version 1. The public Mod and the official extension are separate artifacts; the extension declares an exact dependency on the public Mod version.

The implemented protocol boundary is documented in [protocol-v1.md](protocol-v1.md).

Official-server development must keep gameplay capabilities and their player-facing
world/resource delivery aligned. The mandatory ownership, build, acceptance, and
release rules are in [RESOURCE_FEATURE_ALIGNMENT.md](RESOURCE_FEATURE_ALIGNMENT.md).
The first versioned Academy content manifest is in
[content/academy/v1/manifest.json](content/academy/v1/manifest.json).

## Academy entry policy

The private extension creates `config/infinite_card/official-academy-content.json`.
Its default world is the extension-owned `infinite_card:academy` dimension; the
public overworld is never an Academy import target.
`playerEntryMode` is `DISABLED` by default, so an update never changes an existing
server's spawn behavior. Only enable it after the target world and the Academy spawn
in `content/academy/v1/academy-layout.json` are ready:

- `FIRST_ENTRY`: admit only a connection that just created an official account.
- `EVERY_SAFE_LOGIN`: admit every login that is not resuming PVE, PVP, or a pending PvP flow.
- `requirePveClassroom`: when `true`, PVE deck selection, route choices, and tutorial
  entry are accepted only inside the declared `adventure_classroom` Academy area.
- `requirePvpHall`: when `true`, both players must be in the declared `competitive_hall`
  for invitation, acceptance, and the final ready-to-start validation.
- `requireCollectionArchive`: when `true`, permanent warehouse browsing/recycling and
  PVP deck editing are available only in the declared `collection_archive`.

The extension verifies the configured world and a solid floor with two clear blocks
above it before teleporting. If the Academy content is missing or unsafe, it logs the
problem and leaves the player in place. Active PVE/PVP reconnect behavior always has
priority over Academy admission.

On OFFICIAL startup the extension also reads
`content/academy/v1/manifest.json` from the server directory and validates its
required mode, ruleset version, and card-data version against
`config/infinite_card/server.json`. A missing, malformed, or mismatched manifest
does not import, overwrite, or repair any world content. It disables only new
official PVE/PVP combat-slot allocation; existing players and active sessions are
left untouched. Authorized operators can see `Academy content is unavailable` via
`/icadmin status` and must correct the deployment package before admitting new games.

`config/infinite_card/official-arena-layout.json` is created with
`combatAllocationEnabled: false`. Existing layouts without that field are also
treated as disabled. The extension refuses an explicitly enabled layout that names
`minecraft:overworld`; this is a guard against turning temporary development
coordinates into a live official arena. Enabling the flag is not a substitute for
the required combat-world template and recovery release.

```json
{
  "worldKey": "infinite_card:academy",
  "bootstrapWhitebox": false,
  "playerEntryMode": "DISABLED",
  "requirePveClassroom": false,
  "requirePvpHall": false,
  "requireCollectionArchive": false
}
```

## Academy world import

The official-server extension includes the empty dedicated `infinite_card:academy`
dimension and a versioned vanilla-block Academy template. It is not a copied `world`
save and is never imported automatically. After deploying matching server content and
restarting, a `CONTENT_OPERATOR` or `SERVER_ADMIN` runs:

```text
/icadmin academy import
```

The importer accepts only `infinite_card:academy`, verifies every planned block is
air before writing anything, and rejects repeat imports. It never writes to
`minecraft:overworld`, does not replace existing Academy blocks, and does not import
combat arenas. Import events are appended to the private `official-audit.jsonl` sink.

For rapid building iteration, export the current versioned template without touching
any world blocks:

```text
/icadmin academy export
```

The command overwrites `exports/academy-v1.3.schem` with a Sponge Schematic v2 file
that can be opened by WorldEdit or another schematic editor. Export uses the same
`AcademyWorldTemplate` as the protected importer, so the file reflects the exact
current template rather than an older world save.

For local iteration without starting Minecraft or deploying the server, run this
single Gradle task from the repository root:

```powershell
gradle :official-server:exportAcademySchematic
```

It reads `server/content/academy/v1/academy-layout.json` and overwrites the same
`server/exports/academy-v1.3.schem` output. To choose another output file for a
one-off comparison, pass `-PacademySchematicOutput=exports/academy-test.schem`.

## Start

From the server directory:

```powershell
./start-server.ps1 -Official
```

Omit `-Official` for a local/LAN test server. The switch verifies that both
the public Mod and the private extension are installed before launch.

Use a process supervisor, regular world backups, and a database backup policy before production rollout. Do not expose RCON or an admin API without an explicit authentication and network policy.

## Application roles

Minecraft `ops.json` remains the platform-level owner/console mechanism. Infinite Card
uses a separate UUID-only application role file at
`config/infinite_card/official-admins.json`; it is created empty and never grants a
role from a player name or from `ops.json` automatically.

```json
{
  "schemaVersion": 1,
  "roles": {
    "00000000-0000-0000-0000-000000000000": "SERVER_ADMIN"
  }
}
```

Available roles are `PLAYER`, `MODERATOR`, `GAME_MASTER`, `CONTENT_OPERATOR`, and
`SERVER_ADMIN`. In the current safe administration slice, all non-player roles can
use `/icadmin whoami` and `/icadmin status`; only `SERVER_ADMIN` (or the console / a
platform-level owner) can run `/icadmin reload`. The command reloads this one role
file and keeps the previous assignments if validation fails. It does not grant cards,
currency, rewards, game outcomes, or debug powers.

## Announcements

The private extension creates `config/infinite_card/official-announcements.json` with
an empty list. Announcement text is configured on the server, not supplied by a
client request:

```json
{
  "schemaVersion": 1,
  "announcements": [
    { "id": "maintenance_notice", "message": "Maintenance begins after the current games finish." }
  ]
}
```

`CONTENT_OPERATOR` and `SERVER_ADMIN` can run
`/icadmin announcement broadcast <id>`. Only `SERVER_ADMIN`, console, or a
platform-level owner can run `/icadmin announcement reload`. Broadcast audit logs
record only the actor and announcement ID, not the configured message text.

## Maintenance mode

The private extension creates `config/infinite_card/official-maintenance.json`:

```json
{
  "schemaVersion": 1,
  "enabled": false,
  "message": "The Infinite Card official server is undergoing maintenance."
}
```

When enabled, maintenance mode rejects newly joined non-administrators after the
Fabric connection has been established. It deliberately does not disconnect
existing players or alter active PVE/PVP sessions, so it is an admission-control
step rather than a forced shutdown mechanism. Only the UUID-mapped
`SERVER_ADMIN` role may bypass admission control. `SERVER_ADMIN`, console, or a
platform-level owner can use `/icadmin maintenance reload`; authorized roles can
inspect the active setting with `/icadmin maintenance status`. A failed reload
keeps the last valid configuration in memory.

## Modes

- `LOCAL`: single-player compatibility; legacy world PersistentState remains authoritative.
- `LAN`: the host's Minecraft server is authoritative for the LAN world.
- `OFFICIAL`: authenticated Dedicated Server policy; the server, not the client, owns progression and rewards.

## Building

From the repository root, use the Gradle tasks below. The first task produces the public player Mod; the second produces only the private server extension:

```powershell
gradle build
gradle :official-server:build
gradle :official-server:deployOfficialServerMods
gradle :official-server:officialServerContentZip
```

The third task builds both artifacts and copies the matching pair into `server/mods` without removing Fabric API or other operator-installed mods. IntelliJ IDEA can import the `official-server` Gradle module and use the checked-in `Official Server Deploy` configuration.

The current private data backend is a per-player JSON repository under
`config/infinite_card/official-data` (override with the JVM property
`-Dinfinite_card.officialDataDir=...`). It is an explicit staging backend with
optimistic revisions and atomic writes; it does not import or rewrite existing
world NBT. A PostgreSQL adapter can implement the same repository contract in
the extension without changing the public Mod.

Do not enable `expedition` or `siege` merely because their code exists. Their current public availability remains disabled.

`officialServerContentZip` writes a versioned server-content archive to
`official-server/build/distributions`. Extract its top-level `content/` directory
into the target server directory alongside `mods/`; do not copy it over an existing
world. The archive is an explicit deployment artifact, not a world importer.
