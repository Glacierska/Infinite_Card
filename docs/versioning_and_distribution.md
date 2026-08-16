# Infinite Card Versioning And Distribution

## Current Target

- Minecraft: `1.20.1`
- Fabric Loader: `0.18.4`
- Fabric API: `0.92.7+1.20.1`
- Active candidate: `beta-08011401`
- Expected jar: `Infinite_Card-beta-08011401.jar`

## Snapshot Rule

Snapshot versions use:

```text
beta-SSHHHHHH
```

- `SS`: zero-padded snapshot sequence, `01` through `99`.
- `HH`: Minecraft major version as a two-digit lowercase hexadecimal byte.
- `HH`: Minecraft minor version as a two-digit lowercase hexadecimal byte.
- `HH`: Minecraft patch version as a two-digit lowercase hexadecimal byte.

Examples:

- Minecraft `1.20.1`, snapshot 8: `beta-08011401`
- Minecraft `1.21.0`, snapshot 8: `beta-08011500`
- Minecraft `1.21.11`, snapshot 9: `beta-0901150b`

The sequence identifies the snapshot. It is incremented by
`tools/create_release_record.py`, while the hexadecimal suffix identifies the
Minecraft compatibility target.

## Formal Rule

Formal versions use:

```text
MAJOR.MINOR
```

Examples: `1.0`, `1.1`, `2.0`.

Patch numbers, dates, commit identifiers, `local`, `dev`, and release-record
suffixes are not part of either valid version format. Release dates stay in
`release.json` and changelog metadata.

## Release Records

`assets/release_records/current.json` selects the version used by Gradle. The
version must match either the snapshot or formal rule, and the record directory
must use the same exact name.

Create the next snapshot:

```powershell
python tools/create_release_record.py --status candidate
```

Create a formal release:

```powershell
python tools/create_release_record.py --version 1.0 --status candidate
```

Existing directories with date suffixes are retained only as historical
publishing records. They must not be copied into `current.json` or used as
build-version overrides.

## Multi-Version Strategy

Do not attempt one universal jar first. Fabric and Minecraft APIs differ enough
between Minecraft lines that each target should maintain its own mappings,
dependencies, compatibility suffix, and test pass.

Recommended structure:

```text
Infinite_Card_1.20.1/
Infinite_Card_1.21.x/
```

For each target, keep its own `gradle.properties`, Yarn mappings, Fabric API
version, loader range, release records, and compatibility notes. Port stable
gameplay forward only after the current target is tested.

## Porting Checklist

1. Copy the stable project branch or workspace for the new Minecraft target.
2. Update Minecraft, mappings, loader, and Fabric API properties.
3. Generate a snapshot whose hexadecimal suffix matches that Minecraft version.
4. Run narrow compilation and automated tests.
5. Manually test mode entry and exit, world restoration, inventory restoration,
   card inspection, warehouse, card packs, wax seals, and encyclopedia flows.
6. Have the user produce the release build.
7. Confirm the jar is named only `Infinite_Card-<version>.jar`.
