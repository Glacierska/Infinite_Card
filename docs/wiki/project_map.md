# Project Map

This page describes how the current mod is organized and where future work should go.

## Root Folders

| Path | Purpose | Edit Notes |
| --- | --- | --- |
| `src/main/java/org/max/infinite_card` | Main server/common mod code | Primary gameplay implementation. |
| `src/client/java/org/max/infinite_card` | Client-only screens and network client handlers | Card inspection, warehouse, card-pack GUI, almanac, and advancement helpers live here. |
| `src/main/resources` | Fabric mod metadata and assets | Sounds, lang JSON, item models, textures. |
| `src/balanceTest/java` | Balance simulator and analysis tooling | Use for low-cost balance iteration. |
| `src/test/java` | Unit tests | Add tests for core battle/adventure behavior. |
| `balance` | CSV design data for theme keywords, sigil budgets, and card-theme fit | Treat as balance source material. |
| `docs` | Design docs and wiki | Keep human/AI planning here. |
| `tools` | Utility scripts for BGM and balance runs | Prefer extending existing scripts. |
| `assets` | Development art, screenshots, release assets, generated previews, and generated WAV drafts | Not runtime assets unless copied into `src/main/resources`. |
| `publishing` | Platform copy, publishing templates, emote codes, and versioned final posts | Keep promotional text separate from runtime and visual assets. |
| `run` | Local dev world, logs, crash reports | Useful for debugging, not source. |
| `build` | Gradle output | Never edit manually. |

## Main Packages

| Package | Responsibility | Important Files |
| --- | --- | --- |
| `card` | Card definitions, costs, rarity, sigils, item NBT binding | `BuiltinCards`, `Sigil`, `CardDefinition`, `CardStackData` |
| `battle` | Pure battle model and rules | `BattleState`, `TurnEngine`, `CombatResolver`, `BattleEvent`, `BattleSnapshot` |
| `world` | In-world arena, physical interactions, entities, labels, boss visuals, action animations | `BattleArenaManager` |
| `adventure` | Roguelike run map, nodes, rewards, shops, theme enemy decks | `AdventureSessionManager`, `ThemeEnemyDecks`, `RunState` |
| `inventory` | Hotbar/run items, battle tools, locked items | `AdventureInventoryManager`, `InventoryItemLock` |
| `codex` | Server-side almanac/codex unlock state and item entry points | `MobCodexRegistry`, `NodeCodexRegistry`, `MobCodexItems` |
| `client/codex` | Client almanac/codex GUI | `MobCodexScreen`, `MobCodexClient` |
| `audio` | BGM state machine | `InfiniteCardMusicManager` |
| `lang` | Runtime server-side text lookup | `InfiniteCardTexts`, `PlayerLanguageRegistry` |
| `network` | Client-server sync packets | `InfiniteCardNetworking`, `MobCodexNetworking` |
| `persistence` | Persistent player/run/codex/settings data | `InfiniteCardPersistentState`, `InfiniteCardPlayerDataStore` |
| `settings` | Per-player run settings | `PlayerSettings`, `RunDifficulty` |
| `command` | Player-facing command links plus debug and admin commands | `InfiniteCardCommand`, `InfiniteCardRunCommand`, `InfiniteCardWorldCommand` |

## Current Hotspots

### `BattleArenaManager`

This is the largest and riskiest file. It currently owns:

- Arena creation and restoration.
- Board block layout.
- Player interactions with blocks/entities/items.
- Entity spawning and labels.
- Turn resolution camera and animations.
- Boss visuals and bossbars.
- Physical inventory sync.

Short-term: edit carefully and keep changes localized.

Long-term: split into smaller services:

```text
world/
  ArenaLifecycleManager
  ArenaLayoutBuilder
  ArenaInteractionHandler
  BoardVisualSync
  ResolutionAnimator
  BossVisuals
  BattleToolItems
```

### Boss Logic

Boss logic currently spans multiple files:

- `BattleState`: boss phase state, health, targeting.
- `TurnEngine`: boss action rules.
- `BattleArenaManager`: boss visuals, warnings, bossbar, animations.
- `BattleSessionManager`: enables boss battle based on node theme.
- `InfiniteCardCommand`: debug entry commands.
- `InfiniteCardTexts`: labels and translations.
- `BuiltinCards`: boss card definition.

This is workable but fragile. Future bosses should eventually move behind a small boss rule interface.

### Text And Localization

`InfiniteCardTexts` is a Java map used for runtime text. JSON lang files also exist under resources. Keep both in mind:

- Runtime server messages and generated item names often use `InfiniteCardTexts`.
- Vanilla-style item/model language can use resource JSON.

For now, when adding gameplay-facing text, update `InfiniteCardTexts` first.

## Runtime Assets

| Asset Area | Path |
| --- | --- |
| Item model | `src/main/resources/assets/infinite_card/models/item/card.json` |
| Card texture | `src/main/resources/assets/infinite_card/textures/item/card.png` |
| BGM | `src/main/resources/assets/infinite_card/sounds/bgm` |
| Cues | `src/main/resources/assets/infinite_card/sounds/cue` |
| Sound registry JSON | `src/main/resources/assets/infinite_card/sounds.json` |
| Asset notes | `src/main/resources/assets/infinite_card/README_ADDING_TEXTURE.md`, `src/main/resources/assets/infinite_card/sounds/README_BGM.md` |
| Development card art | `assets/card_art_assets` |
| Development mob images | `assets/mob_images` |
| Release screenshots | `assets/screenshots` |

## Verification Commands

Use these from the project root:

```powershell
.\gradlew compileJava
.\gradlew test
.\gradlew runClient
```

The known approved direct Gradle path in this workspace is:

```powershell
C:\Users\glaci\.gradle\wrapper\dists\gradle-9.2.1-bin\2t0n5ozlw9xmuyvbp7dnzaxug\gradle-9.2.1\bin\gradle.bat compileJava
```

