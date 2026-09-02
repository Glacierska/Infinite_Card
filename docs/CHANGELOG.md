# Changelog

## 2.1 - 2026-08-31

### Added

- Integrated the Mire Toad into the normal Swamp Adventure Boss route and connected the Plains Frontier story pack to normal runs.
- Added shared Boss player-health rules: Newcomer `18`, Intern `16`, Veteran `14`, Master and Infinite `12`.

### Changed

- Village Raid now restores `1` player health after each cleared wave, without exceeding the active difficulty cap.
- Removed Flower cards from the Village Raid side deck. The base side deck now contains `8` Villagers and `3` Bread; event rewards that previously added Flowers now add Villagers.

### Fixed

- Completed Village Raid event exits and normal-route Boss routing for the Swamp theme.
- Updated outdated side-deck regression expectations after the Flower-to-Villager change.

## 2.0 - 2026-08-19

### Added

- Added the Chaos system: card-instance identity, staged Chaos phases, deterministic route activation, dynamic research routes, Dead Sea Scroll chapters, Chaos Codex rituals, and Transgression Phase II.
- Added the boundary Sigils and their persistence, source tracking, combat effects, colored overhead display, and dedicated icons.
- Added data-driven Village Raid and Swamp Corruption story packs with branching events, testimonies, causal flags, and Boss modifiers.
- Added Chaos-aware Adventure deck construction, difficulty rules, and RunBrowse card-strength and theme-spawn analysis.

### Changed

- Reworked Dissonance, Disorder, and Transgression rolls so phase transitions replace the source card and use the current random Sigil rules.
- Updated card inspection to show phase, source, rarity, wrapped attributes, special headers, and instance data separately.
- Kept Adventure and Competitive as the formal playable modes while Expedition and Siege remain debug-supported.

### Fixed

- Fixed ritual slot state, transformation persistence, stale Sigil data, one-run transformation limits, and warehouse restoration.
- Fixed Slime/Magma Cube token splitting, inaccessible card delivery, main-deck Chicken leakage, card model overlaps, and Chaos Codex naming.
- Fixed research-route coverage and RunBrowse startup issues caused by stale dashboard integration.

## beta-08011401 - 2026-08-15

### Added

- Added warehouse-backed Adventure deck construction. Players can save multiple starting decks, left-click a valid profile to start immediately, and right-click to edit it.
- Added difficulty-specific starting-deck limits: ordinary-card capacity rises from 6 to 9, chaos-card capacity rises from 0 to 3, and higher difficulties progressively allow Superposition, Disorder, and Transgression cards.
- First introduced the Chaos system: persistent card-instance identities, five explicit phases, deterministic depth-based activation, hidden dynamic routes, Awakening and Superposition trials, five Dead Sea Scroll chapters, and the Chaos Codex ritual interface. beta-07011401 did not contain Chaos content.
- Added five boundary Sigils: Gray Area, Shabriri's Grape, Transcendent Ascension, Zero-Sum Wager, and Life Link. Boundary effects use source tracking, Roman-numeral transcendence coefficients, separate overhead colors, and snapshot/NBT persistence.
- Added independent 16x16 pixel icons for all seven chaos-system Sigils. Shabriri's Grape follows the owner-provided reference; no unapproved AI art was introduced.
- Added Village Raid story content, elite variants, captain cards, Illusioner disruption, and a seven-wave raid encounter with Villager, Flower, and Iron Golem encounter cards.
- Added six starter warehouse cards for first-time players and prevented recycling the collection below six total cards.

### Changed

- Adventure starting decks now resolve directly from warehouse copies, sealed cards, and archived chaos instances. Item cards are rejected, ownership is revalidated before launch, and transformations replace the original instance instead of creating a duplicate.
- A normal battle reaching pressure `+10` now waits until the enemy turn ends before confirming victory; pressure `+12` still wins immediately, while `-10` still loses immediately.
- Chaos activation is determined during route progression rather than at run start. Once activated, the regenerated route supplies events, battles, elites, testimony, and causal choices needed for the selected trial.
- Entering Disorder clears previous Sigils and keeps only `CHAOS`; entering Transgression clears them again and grants one random boundary Sigil. Formal Transgression rolls coefficients with `25% / 40% / 25% / 10%` weights for `I / II / III / IV`.
- Card tooltips and inspection now show phase and source on every card, keep instance data at the bottom, color major fields, wrap long lines, and use decorative headers for special items.
- The rules codex now uses concise event summaries while live route events use the expanded narrative text. Chaos knowledge remains outside the normal mob codex and is revealed through collected scroll chapters.
- Formal mode selection is temporarily limited to Adventure and Competitive. Expedition and Siege implementations, persistence, and debug recovery paths remain in the project but cannot start through normal entry.

### Fixed

- Fixed Superposition candidates so they come from the deck chosen before the run, retain their warehouse source, update immediately in the active run, and return to the same warehouse instance after a successful clear.
- Fixed repeated transformations in one run, stale Sigil lists after instance replacement, accidental wax-seal replacement, and ritual transactions that could retain invalid target or sacrifice references.
- Fixed Slime and Magma Cube deaths so board-token splitting does not also create roaming vanilla child entities.
- Fixed card items being delivered into inaccessible inventory slots instead of the protected hotbar flow.
- Fixed Adventure pack and deck routing so Chicken remains a side-deck resource instead of entering the main deck.
- Fixed the Chaos Codex title, second-run Adventure state checks, warehouse item naming, and several card model overlaps involving portraits, costs, Sigil rows, and item-card scale.

### Known Limitations

- Expedition and Siege are intentionally unavailable from formal mode rotation for this release; only Adventure and Competitive should be advertised as playable entry points.
- Runtime automation covers configuration, battle rules, transformation transactions, snapshots, and NBT round trips. A full real-client pass is still required for death, cross-dimension recovery, disconnect recovery, dynamic-route completion, ritual recovery, and final item restoration.

### Validation

- Passed the complete JVM test suite: 498 tests, 0 failures.
- The release build and formal client smoke test remain owner release gates; Codex did not run `build`, `clean build`, or `runClient`.

## beta-06011401 - 2026-07-29

### Added

- Added Expedition as the third formal game mode alongside Adventure and Competitive. Expedition uses separate preparation, staging, and mission states with dedicated nine-slot hotbars.
- Added warehouse identity selection for Zombie, Skeleton, and Creeper cards. Each identity provides a persistent companion and its own configurable active abilities.
- Added the Plains Ruins and Swamp Lost Supplies missions. Missions use locate, clear, interact, defend, and return objectives instead of the card-battle board.
- Added three data-driven Plains Ruins structures with real relic containers, guardian encounters, terrain snapshots, and automatic terrain restoration.
- Added an Expedition campaign loop with coins, a staging shop, an Expedition backpack, repeatable sorties, revive limits, victory requirements, logs, and seal-linked history records.
- Added Expedition partner, trick, and function cards, including Wolf Companion, Restorative Bread, Concussion TNT, and Partner Recall.
- Added three linked Expedition chapters to the in-game encyclopedia covering entry, mission controls, rewards, failure, and campaign completion.

### Changed

- Extended protected player-inventory handling across every Expedition state so normal items are quarantined while Expedition owns the hotbar and restored after leaving the mode.
- Expanded Expedition snapshots to preserve remaining cooldowns, card uses, selected actions, companion state, marked targets, defense timing, spawned waves, surviving guardians, and temporary partners.
- Made structure placement reject block entities, occupied clearance, artificial ground, active Expedition structures, and areas reserved by offline Expedition snapshots.
- Changed mission failure so death, leaving the mission dimension, or an invalid reconnect consumes a revive and returns to staging or ends the campaign when the limit is exceeded.

### Fixed

- Fixed defense objectives restarting their timer or replaying completed waves after reconnecting or restarting the server.
- Fixed Expedition guardians dropping normal loot, wandering outside their configured encounter range, or failing to engage immediately.
- Fixed Skeleton companions spawning without bows and daytime Spiders waiting for the player to attack first.
- Fixed replenished trick cards remaining unusable, and fixed staging-shop purchases not refreshing the displayed coin count.
- Fixed legacy hotbar snapshots being restored on top of the protected full-inventory stash after mission recovery.

### Known Limitations

- Identity companions currently respawn at full health when killed instead of applying a lasting campaign penalty.
- Expedition history is written to sealed-card data, but the card-inspection UI does not display that history yet.
- Collectible card finishes still do not add finish-specific creature glow during live battles.

### Validation

- Passed `compileJava` and `compileClientJava`.
- Passed all 201 JVM tests.
- Passed strict source and formal-output resource validation: 48 manifest paths, 0 warnings.
- Full release build is reserved for the project owner.

## Release Candidate - 2026-07-27

### Added

- Added Friendly PvP to the formal runtime. Players can switch modes from the hotbar, select an online opponent, invite them through MessageBar, confirm Ready, and play on a shared four-lane entity board.
- Added formal 12+8 PvP deck construction with separate main- and side-deck rules, copy limits, saved profiles, and a complete legal card pool independent of warehouse ownership.
- Added complete PvP exits for invitation rejection or expiry, pre-match cancellation, surrender, negotiated draws, action timeout, disconnect grace, and automatic disconnect defeat.
- Added persistent protection for ordinary player items temporarily isolated by an active Infinite Card session.

### Changed

- Unified Infinite Card GUI transitions so linked screens preserve the cursor position instead of repeatedly recentering it.
- Competitive mode, its deck builder, full competitive codex, event listeners, and MessageBar command links are no longer controlled by the Debug-content switch.

### Fixed

- Fixed PvP terminal cleanup so player-state protection remains active until attack animations, arena restoration, inventory restoration, and session cleanup have all completed.
- Fixed stale PvP hand cards and tools surviving a failed session recovery; orphaned runtime items are removed before the normal mode hotbar is restored.
- Fixed pending invitations allowing a player to switch modes before cancelling or resolving the invitation.

### Known Limitations

- Collectible card finishes are currently represented in warehouse, item, and inspection presentation only. Finish-specific creature glow is not available during live battles in this candidate.

### Validation

- Passed `compileJava`.
- Passed `compileClientJava`.
- Passed all 177 JVM tests.
- Passed strict source and formal-output resource validation: 48 manifest paths, 0 warnings.
- Full release build is reserved for the project owner.

## Unreleased - 2026-07-25

### Added

- Added the new card inspection experience with a cleaner translucent panel, 3D drag rotation, card zoom support, and sharper high-resolution card artwork for inspection.
- Added collectible card finishes. Iron, holographic gold, and diamond finish cards can now appear in the normal reward flow with low drop rates.
- Added a card pack reward flow. Completed runs can now grant an Adventure Card Pack that is stored in the warehouse, inspected, opened through a vanilla-style GUI, and resolved into collectible card choices.
- Added the card warehouse recycle bin. Players can now enter recycle mode, mark unwanted cards or packs, and destroy them intentionally after a second click.
- Added wax seal collection support. Players can choose where to place a seal during collection, and sealed metadata is stored on the item instead of requiring duplicate card registrations.
- Added pack-opening audio cues using vanilla Minecraft sounds, including distinct reveal feedback for special card finishes.
- Added debug-only entries and commands for checking card packs, special card finishes, wax seals, and sound cues without adding those debug resources to the normal gameplay pool.
- Added release records for publishing builds, including per-version changelog drafts, screenshots, platform copy, and Gradle build-version binding.

### Changed

- Reworked card item visuals around the current layered card-art pipeline, including clearer cost, attack, health, sigil, front, back, edge, and finish resources.
- Updated diamond card visuals with a dynamic prism-style background and angle-reactive diamond pattern treatment.
- Updated gold and diamond special-card reveal presentation so higher-rarity pulls feel more distinct.
- Updated warehouse behavior so card packs are stored as collection objects first, then transfer their run metadata to the selected card after opening.
- Updated card-pack GUI behavior so reopening an already confirmed pack returns to the revealed result state instead of resetting the pack flow.
- Updated message bar and adventure flow copy so routine progress links are less noisy during battle.

### Fixed

- Fixed the tutorial battle failure flow so it no longer leaves normal adventure node choices in the hotbar after a failed standalone tutorial.
- Fixed magma cube death behavior so it creates small magma cubes instead of normal slime units.
- Fixed Wither so it now suppresses death-trigger sigils without applying ongoing damage.
- Fixed death-trigger suppression to include split, explosion on death, web on death, infest, and resource on death.
- Fixed boss defeat collection tracking so defeated bosses can appear correctly in the almanac.
- Fixed Infinite Card marker items so protected marker items cannot be placed.
- Fixed the abandon-run flow by adding a second confirmation step.
- Fixed card-pack model seams and trimmed the most obvious transparent gaps between the front and side faces.
- Fixed stale battle tests so card-balance edits no longer break sacrifice-cost logic tests.

### Validation

- Passed `gradle test`.
- Passed `gradle build`.

## Unreleased - 2026-07-15

### Added

- Added language switching to the in-game Settings hotbar. Players can now switch between English and Simplified Chinese without using commands.
- Added first-launch client language detection. When the client can detect a China-region startup environment, Infinite Card applies Simplified Chinese automatically; otherwise it falls back to English.
- Added player/server global configuration support for the default language through `config/infinite_card/config.json`.

### Fixed

- Fixed run route generation so map layers no longer collapse wide branches into narrower layers in a way that forces unrelated paths to merge.
- Fixed route graph consistency between the native Minecraft Advancements page and the actual hotbar node choices.
- Fixed generated routes that could repeat the same battle theme on a single path.
- Fixed generated routes that could duplicate battle themes within the same route depth.
- Fixed route generation cases where leaf nodes could fail to lead cleanly toward the final boss.

### Changed

- Improved route parent-child assignment so branches stay more readable and better match the choices the player can actually select.
- Improved theme selection fallback logic so the generator expands the legal theme pool before relaxing route constraints.
- Refreshed localized UI after language changes, including adventure hotbar items, battle labels, and run progress data.

### Validation

- Passed `gradle test`.
- Passed `gradle build`.
