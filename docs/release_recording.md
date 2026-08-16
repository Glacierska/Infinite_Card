# Release Recording Workflow

Infinite Card keeps one publishing bundle per build version under
`assets/release_records/`. The active version in
`assets/release_records/current.json` is written into `fabric.mod.json`, the
jar manifest, and the jar filename.

## Version Names

Only two public version formats are valid:

```text
Snapshot: beta-SSHHHHHH
Formal:   MAJOR.MINOR
```

- `SS` is the zero-padded snapshot sequence from `01` to `99`.
- `HHHHHH` is the three-part Minecraft version encoded as two-digit lowercase
  hexadecimal bytes.
- Minecraft `1.20.1` becomes `01 14 01`, so snapshot 8 is
  `beta-08011401` and its jar is `Infinite_Card-beta-08011401.jar`.
- Formal releases use names such as `1.0` or `1.2`, producing jars such as
  `Infinite_Card-1.2.jar`.

Dates are release metadata only. Do not append dates, local-build markers, or
other development suffixes to a version. Existing date-suffixed directories
are read-only historical records and must never become the active build.

## Standard Flow

1. Update `docs/CHANGELOG.md` with player-facing changes.
2. Create the next snapshot record automatically:

```powershell
python tools/create_release_record.py --status candidate
```

3. For a formal release, provide the version explicitly:

```powershell
python tools/create_release_record.py --version 1.0 --status candidate
```

4. Add final screenshots while creating or refreshing a record:

```powershell
python tools/create_release_record.py --version beta-08011401 --status candidate --force `
  --screenshot assets/screenshots/warehouse.png `
  --screenshot assets/screenshots/card-pack-gui.png
```

5. Edit the generated platform drafts under
   `assets/release_records/<version>/platform/`.
6. Confirm that the active version, record directory, and expected jar filename
   match before the user performs the release build.

```powershell
.\gradlew printReleaseInfo
```

The expected output jar is:

```text
build/libs/Infinite_Card-<version>.jar
```

## Explicit Overrides

`-PreleaseVersion` and `IC_RELEASE_VERSION` remain available for controlled
packaging, but the supplied value must still follow one of the two public
formats. Public uploads must have a matching release-record directory.

```powershell
.\gradlew printReleaseInfo -PreleaseVersion=beta-08011401
$env:IC_RELEASE_VERSION='1.0'; .\gradlew printReleaseInfo
```

## Publishing Bundle

- `release.json`: authoritative metadata and screenshot list.
- `changelog.md`: player-facing changelog for this version.
- `screenshots/`: final images to upload.
- `platform/mod_platform.md`: mod-platform draft.
- `platform/social_zh.md`: Chinese social copy.
- `platform/social_en.md`: English social copy.
