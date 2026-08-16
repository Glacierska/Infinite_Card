# Vibe Coding Playbook

This page is a practical guide for future AI-assisted coding sessions.

## Golden Rule

Before editing, identify which layer owns the behavior:

```text
Card data -> card package
Battle legality/rules -> battle package
World interaction/visuals -> world package
Run flow/rewards/nodes -> adventure + inventory packages
Client GUI -> client package + network package
Localization -> lang package and resources
Balance simulation -> src/balanceTest + balance CSVs
```

Most features require two edits: one for the actual rule and one for presentation.

## Managed Entity Principle

Any creature spawned by an Infinite Card mode as a board unit, partner, defender, enemy, boss, preview, or objective is a managed game actor. Treat vanilla mob behavior as denied by default: only behavior explicitly declared by that mode's rules may remain active.

Required implementation checklist:

1. Disable environmental side effects that are not part of the rule set, including sunlight burning, drowning, unwanted fire immunity, freezing, suffocation, and automatic transformations.
2. Replace vanilla faction and target selection with session-authoritative targeting. Passive or neutral creatures must not follow, become angry at, retaliate against, or attempt to attack players unless the mode explicitly assigns that target.
3. Disable ordinary item, equipment, and experience drops; disable loot pickup. A mode reward must be produced by the mode's reward system, never by the spawned entity's vanilla loot table.
4. Suppress undeclared reinforcement, conversion, splitting, breeding, ownership, despawn, portal travel, block griefing, and other lifecycle behaviors. Explicitly reimplement the few vanilla-inspired mechanics the mode adopts so they remain bounded by session id and cleanup rules.
5. Do not rely on `setTarget` or `extinguish` only at spawn time. Enforce invariants during the session tick, damage gate, death callback, loot callback, and reconnect restoration as appropriate.
6. Mark every managed entity with its mode and session id, and remove or restore it on every victory, failure, abandon, disconnect, restart, and incompatible-snapshot exit.
7. Test at least daylight, player proximity, player attacks, friendly fire, death drops, XP, equipment, block interaction, boundary escape, reconnect, and cleanup for every new managed entity type.

Vanilla animations, models, navigation, and sounds may be reused when they do not introduce undeclared gameplay. Reusing a vanilla entity type never implies accepting its full vanilla behavior set.

## Add A New Creature Card

Edit checklist:

1. Add definition in `BuiltinCards`.
2. Register it in `BuiltinCards` static block.
3. Add entity mapping in `BattleArenaManager.entityTypeFor`.
4. Add name in `InfiniteCardTexts`.
5. Add it to relevant theme decks in `ThemeEnemyDecks`.
6. Add codex portrait handling if the default head projection is wrong.
7. Update `docs/mob_card_deck.md` or this wiki if the card is important.
8. Run `compileJava`.

Risk:

- If the entity is too large, it may overlap labels or slots.
- If it has a new sigil, the battle rule and display text both need updates.

## Add A New Sigil

Edit checklist:

1. Add enum in `Sigil`.
2. Add rule logic in `CombatResolver`, `TurnEngine`, or `BoardUnit`.
3. Add text in `InfiniteCardTexts` for `sigil.*` and `sigil_summary.*`.
4. Add display handling if the sigil is dynamic.
5. Add simulator logic if it affects balance.
6. Update `balance/sigil_budget.csv`.
7. Run `compileJava` and relevant tests.

Rule of thumb:

- Static creature ability: `CombatResolver` or `BoardUnit`.
- Item-applied temporary trait: `TurnEngine` plus `BoardUnit` dynamic sigils.
- Visual-only label: `BattleArenaManager`, but avoid visual-only mechanics.

## Add A New Boss

Current boss system is not abstracted, so a boss touches several files.

Edit checklist:

1. Add boss card in `BuiltinCards`.
2. Add boss state fields and phase methods in `BattleState`.
3. Add boss action in `TurnEngine`.
4. Add debug start method in `BattleSessionManager`.
5. Add command in `InfiniteCardCommand`.
6. Add boss arena theme detection and debug arena in `BattleArenaManager`.
7. Add boss entity spawn, warning label, bossbar, death animation, attack cue in `BattleArenaManager`.
8. Add labels and card name in `InfiniteCardTexts`.
9. Add boss theme to `AdventureSessionManager.randomBossTheme` if it should appear naturally.
10. Add boss enemy prelude deck in `ThemeEnemyDecks`.
11. Run `compileJava`.
12. In game, test debug command, pressure transition, boss death, map return, item cleanup, bossbar cleanup.

Strong recommendation:

- Before adding a fourth boss, extract a small boss lifecycle helper or `BossRules` abstraction.

## Add A New Route Node Feature

Edit checklist:

1. Decide whether it is a node type or a theme-specific event.
2. Update `AdventureSessionManager` for run state and rewards.
3. Update `AdventureInventoryManager` if new hotbar items are needed.
4. Update `NodeCodexRegistry` if the feature should be tracked.
5. Update localization.
6. Add docs in `game_design.md` if it changes the core loop.

## Add BGM Or Sound

Edit checklist:

1. Put final OGG in `src/main/resources/assets/infinite_card/sounds/bgm` or `cue`.
2. Register it in `sounds.json`.
3. Register sound event in `InfiniteCardSounds`.
4. Route playback in `InfiniteCardMusicManager`.
5. Document intent in `docs/music_system.md` if it is a new music state.
6. Run `compileJava`.
7. Test in `runClient` with BGM setting on/off.

## Add Or Change Localization

Edit checklist:

1. Add runtime text to `InfiniteCardTexts`.
2. Add resource JSON text if item/model language needs it.
3. Search for raw English strings near the feature.
4. Test `/ic lang zh_cn` and `/ic lang en_us`.
5. Confirm held items, labels, actionbar, bossbar, books, and GUI update.

## Add Or Transition An Infinite Card GUI

Minecraft centers the cursor when a screen is closed to `null`: `Mouse.lockCursor()` writes the window center into both the internal mouse state and GLFW. If another GUI opens after that short gap, `Mouse.unlockCursor()` keeps the centered position. This is the root cause of cursor jumps between server-backed containers and client screens.

Required implementation rules:

1. Open client-created screens through `GuiTransitionCursor.openScreen`; do not add direct `MinecraftClient.setScreen(new ...)` calls.
2. Wrap every Infinite Card `openHandledScreen` title with `InfiniteCardScreenMarker.mark(...)` so generic vanilla container screens can be identified without visible title changes.
3. Keep intentional exits to gameplay as `setScreen(null)`. The transition service only restores a saved position when another Infinite Card screen appears within its short transition window.
4. Do not add screen-specific mouse keepers or permanently suppress vanilla cursor centering. Cursor preservation belongs to the single transition service.
5. Regression-test warehouse -> card pack, card pack -> wax seal placement, card pool -> inspection, PvP deck selection -> editor, and progress/guide/codex transitions. Also confirm first opening from gameplay still uses vanilla centering.

## Saved Build List Interaction

Saved deck and build lists use one consistent primary/secondary action pattern:

1. Left click is the primary action: select the saved build and immediately continue into the game or workflow after server-side validation.
2. Right click is the secondary action: open that saved build for editing without starting the game.
3. Keep validation and session creation on the server. A failed left-click start keeps the list open and shows the authoritative error instead of opening the editor or partially starting a session.
4. Put the exact left/right-click actions in the entry lore. New saved-build screens should reuse `SavedBuildClickPolicy` instead of defining reversed local semantics.

## Balance Change Workflow

1. Update design intent in `balance/*.csv`, `docs/mob_card_deck.md`, or the balance simulation docs.
2. Run simulator with enough cases.
3. Change numbers in `BuiltinCards` or enemy pacing in `TurnEngine`/`ThemeEnemyDecks`.
4. Run simulator again.
5. Test one manual run in `runClient`.
6. Record what changed in `development_tasks.md` or a balance note.

## Safe Verification

### Build Ownership

Full and release builds are user-owned. Codex must not proactively run `build`, `clean build`, or an equivalent full-build task. Unless the user explicitly requests a full build in the current task, Codex verification is limited to `compileJava`, `compileClientJava`, `test`, and balance-required `balanceTest`.

At handoff, Codex must state which narrow checks were run and leave the full build to the user. This avoids Gradle/Loom cache contention with the IDE, `runClient`, resource previews, and other development processes.

Minimum compile check:

```powershell
C:\Users\glaci\.gradle\wrapper\dists\gradle-9.2.1-bin\2t0n5ozlw9xmuyvbp7dnzaxug\gradle-9.2.1\bin\gradle.bat compileJava
```

Gradle / Loom cache lock discipline:

- Do not run `build` or `clean build` during normal Codex development; these commands are reserved for the user.
- Prefer narrow incremental checks: `compileJava`, `compileClientJava`, targeted `test`, and required `balanceTest`.
- A full build is permitted only when the user explicitly requests it in the current task.
- If `clean` fails with `Unable to delete directory build/...`, do not repeatedly retry the same command. Stop Gradle first with `.\gradlew --stop`, close `runClient`, IDE previews, open test reports, and then retry once.
- Do not build while `runClient` is still open unless the task explicitly needs a live client. Close the Minecraft client before release builds.
- For formal release/resource-boundary verification, use `.\gradlew processResources --rerun-tasks` followed by `python tools\validate_resource_assets.py --strict --check-formal-build-output`.

Useful gameplay debug commands:

```mcfunction
/ic battle boss ghast
/ic battle boss warden
/ic battle boss wither
/ic battle state
/ic run start
/ic lang zh_cn
/ic lang en_us
```

## Common Failure Patterns

- Rule works but visual does not update: check `BattleSnapshot` and `BattleArenaManager.syncArena`.
- Visual exists but rule does not happen: check `TurnEngine`, `CombatResolver`, or `BattleState`.
- Bossbar gets stuck: check arena cleanup and `detachPressureBar`.
- Text remains English after language switch: check `InfiniteCardTexts`, item stack refresh, and label respawn.
- Entity is too large or labels overlap: adjust spawn height, label stacking, or use a proxy visual entity.
- Battle ends but run does not continue: check `AdventureSessionManager`, `BattleArenaManager` cleanup, and inventory sync.

## Editing Discipline

- Keep behavior changes small.
- Do not mix balance changes with architecture refactors.
- Do not edit `build/` output or `run/` world data as source.
- Prefer adding tests or simulator coverage when changing battle rules.
- After touching `BattleSnapshot`, search for every constructor call.
- After touching bosses, test at least one debug boss command.
