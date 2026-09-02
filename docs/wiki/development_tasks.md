# Development Tasks

This is the living task board for near-term Infinite Card development.

## Current Plan

### Temporary Owner Directive: Two-Mode Development Focus

> Temporary as of 2026-08-05. Delete this entire subsection when the owner requests that Expedition and Siege be restored.

- Formal mode availability is limited to `ADVENTURE` and `COMPETITIVE`. The mode clock must rotate only between these two modes.
- `EXPEDITION` and `SIEGE` remain implemented but unavailable through formal mode selection and normal player entry. Existing source, configuration, persisted progress, and debug-only tools must not be deleted.
- A saved disabled-mode selection is treated as `ADVENTURE` at runtime. An already active saved Expedition or Siege session may restore only so the player can reach its existing safe exit; no new formal session may begin.
- Until this directive is removed, prioritize Adventure/PvE content and Competitive/PvP development. Expedition and Siege receive only compatibility, data-safety, or release-blocking fixes.
- Restoration requires re-enabling both modes in `CardGameMode`, restoring the four-mode rotation tests, deleting this subsection, and updating the P0 statuses and execution order below.

### PvE Difficulty Ladder Gate

- `MASTER` is the current highest Adventure/PvE difficulty. It targets a roughly 15% clear rate and is intentionally available immediately for public challenge testing.
- Do not implement a difficulty above `MASTER` until at least one real player reports and demonstrates a complete `MASTER` run. Record that validation in release feedback before opening the next difficulty task.
- New top difficulties must extend the existing ladder instead of replacing or silently retuning lower tiers. Each addition needs explicit starting pressure, starter deck, enemy density, affix frequency, localization, persistence compatibility, and a balance probe.
- PvP remains symmetric and does not inherit PvE difficulty multipliers. PvP difficulty should come from deck construction, opponents, matchmaking, and format rules.

### Formal Animation Debug Retention

- The Chaos Codex ritual and Adventure Card Pack opening use their vanilla-container animation implementations in formal gameplay.
- Keep `/ic debug chaos ritual_animation` and `/ic debug card_pack animation`, their handlers, client screens, timelines, and focused tests for later visual and audio tuning.
- Formal handlers remain registered independently from `DebugContent`; Debug screens may replay, while formal screens commit state first, play once, and return to the owning GUI.
- Closing a formal animation early must never roll back, repeat, or duplicate the committed ritual or locked card-pack results.

### P0 User-Dictated Priorities

P0 only records and refines directions explicitly dictated by the project owner. Do not add inferred P0 items here; optimization is limited to clarifying wording, scope boundaries, dependencies, and execution order.

Core goal for the current P0 batch: attract new players, help them understand the mod quickly, increase mod exposure, and prioritize playability over strict balance or private-server authority.

For P0-03 through P0-06, “complete” means the owner-requested concept or architecture specification is complete. Runtime implementation is not implied unless it is later added as a separate owner-directed P0 item.

| ID | Status | Task | Scope / Result | Deliverable |
| --- | --- | --- | --- | --- |
| P0-01 | OPEN | Finish four item card visuals | Keep the current direction conservative unless new art direction is dictated. The four item cards are `bread`, `tnt`, `fireball_block`, and `wool`. | `resources`, `assets/card_art_assets`, `tools` |
| P0-02 | OPEN | Create wax seal texture set | Add texture concepts for multiple wax seal variants. Seal data should remain item-NBT-driven and rendered only during card inspection unless a later direction changes this. | `resources`, `client`, `inventory`, `assets/card_art_assets` |
| P0-03 | RELEASE CANDIDATE | Complete PvP mode concept | Friendly 1v1 now ships in formal runtime with a shared entity arena, PvE-style labels and animation flow, independent competitive hotbars, 12+8 deck construction, invitation/Ready MessageBar actions, surrender, negotiated draws, disconnect timeout, shared warehouse access, an isolated full codex, persistent match history, and safe inventory rollback when a session cannot survive a restart. Cross-restart match continuation and network observer snapshots remain open. | [Mode system design: PvP](../mode_system_design.md#3-p0-03-pvp-模式概念) |
| P0-04 | SPEC COMPLETE | Complete private-server crossover mode concept | The private expedition loop, provider contract, dependency handling, data boundary, asset policy, and mandatory separation from the public jar are frozen. | [Mode system design: private crossover](../mode_system_design.md#4-p0-04-私人服务器联动模式概念) |
| P0-05 | SPEC COMPLETE | Draft initial concepts for other modes | Daily challenge, card puzzles, quick draft expedition, campaign, endless tower, and co-op boss candidates are evaluated without promoting them into P0. | [Mode system design: candidates](../mode_system_design.md#5-p0-05-其他模式候选) |
| P0-06 | SPEC COMPLETE | Plan cross-mode resource and entry configuration | The single mode hub, mode config contract, resource ownership, card identity, warehouse boundaries, settings layers, fallbacks, and migration rules are frozen. | [Mode system design: resources and entry](../mode_system_design.md#6-p0-06-跨模式资源与入口配置) |
| P0-07 | TEMPORARILY DISABLED / IMPLEMENTATION RETAINED | Build one fourth-mode playable concept | The Siege concept implementation remains in source and persisted data, but formal entry is disabled by the current two-mode owner directive. Only compatibility, data-safety, and release-blocking fixes are in scope until restoration. | [Siege complete concept](../siege_mode.md) |
| P0-08 | PAUSED BY OWNER DIRECTIVE | Deepen the three non-Adventure modes | Competitive development continues as part of the active two-mode focus. Expedition and Siege depth work is paused until the temporary directive is removed. | [Mode system design: post-concept depth](../mode_system_design.md#811-p0-08概念版后的三模式深化) |

### Current Execution Order

1. Expand and stabilize Adventure/PvE content, encounter variety, event chains, onboarding, and release readability.
2. Deepen Competitive/PvP deck construction, match flow, records, balance feedback, and runtime exit coverage.
3. Keep Expedition and Siege source, configuration, persistence, and debug boundaries compatible without adding new gameplay depth.
4. Continue to exclude debug-only commands, items, and preview assets from formal builds.
5. When the owner restores the paused modes, remove the temporary directive and re-plan Expedition and Siege as separate development tracks.

### Official Server Architecture Baseline

Official-server work follows [the official server architecture record](../official_server_architecture.md). It is a separate staged track: release and permission baseline, controlled battle-slot world, account/warehouse/economy/message data boundary, authoritative PvE, authoritative PvP, then operations. It must not re-enable Expedition or Siege, alter `assets/` or `tools/` publication policy, or automatically rewrite existing player saves.

### Existing Backlog

| Priority | Task | Why | Likely Files |
| --- | --- | --- | --- |
| P1 | Add beginner tutorial battle / tutorial node | Teach draw, play, sacrifice, pressure victory, and boss-phase basics before normal random runs. This is the highest-impact pre-release content item for first-time players. | `adventure`, `inventory`, `battle`, `world`, `lang`, `docs` |
| P1 | Improve battle readability and warning label stacking | Large mobs, bosses, sigils, warnings, and lane labels must stay readable in screenshots and normal play. This directly affects first impressions. | `world`, `battle`, `lang` |
| P1 | Add lightweight battle statistics export | Replace the deprecated feedback system with objective local telemetry: per-card draw/play/death/kill counts, per-node win/loss, turns, pressure curve. | `battle`, `adventure`, `persistence`, `tools`, `docs` |
| P2 | Expand item cards around defense, tempo, and sacrifice | More item choices make rewards, shops, and deckbuilding less creature-only without requiring a new boss or full system rewrite. | `card`, `battle`, `inventory`, `lang`, `balance` |
| P2 | Implement more theme-driven sigils | Convert existing theme identity into mechanics so weak parallel cards can gain identity without pure stat inflation. | `card`, `battle`, `lang`, `balance`, `sim` |
| P2 | Add route event choice UI improvements | Make event text and A/B choices clearer, especially for events that modify deck, pressure, next battle, or theme rewards. | `adventure`, `inventory`, `client`, `lang` |
| P2 | Prototype card visual styles | Test three card presentation styles: spawn-egg compatible cards, living mob-head cards for key creatures, and full card art with portrait, stats, cost, and sigil icons. | `card`, `inventory`, `client`, `resources`, `lang` |
| P2 | Tune Ender Dragon and Wither boss presentation | Current boss logic exists, but visual pacing, label placement, and mechanic readability still need runClient tuning before release. | `world`, `battle`, `lang` |
| P2 | Add card upgrade and transformation rewards | Roguelike progression needs more than adding cards. Let rest nodes, events, or elite rewards improve a chosen card, transform a weak card, or add a sigil. | `adventure`, `card`, `inventory`, `lang`, `balance` |
| P2 | Add cursed and burden cards | Add negative deck objects for risk-reward events, boss penalties, and high-value rewards. This creates meaningful costs beyond pressure changes. | `card`, `battle`, `adventure`, `lang`, `balance` |
| P2 | Implement PvE parallel storyline system and Village Raid event pack | Adopt the run-level story layer with `village_defense`, `raid_threat`, `wild_corruption`, and `ancient_echo`; use Village Raid as the first package with Village Aid, Raid Remnant, Banner At Crossroads, Evoker Ritual, and Village Evacuation. | [PvE storyline spec](../pve_storyline_system.md), `adventure`, `data`, `inventory`, `lang` |
| P2 | Add elite encounter variants per storyline package | Give each story package 2-3 elite variants with distinct enemy decks, flags, and opening pressure; first target is the Village Raid trio `raid_banner_patrol`, `illusion_ambush`, and `evoker_vanguard`. | [PvE storyline spec](../pve_storyline_system.md#8-village-raid-精英战变体), `adventure`, `battle`, `lang`, `balanceTest` |
| P2 | Add cross-mode theme pack content alignment | Treat `village_raid` as the first theme pack and keep Adventure events, PvP official preset decks, Expedition tasks, and Siege waves aligned instead of expanding each mode in isolation. | [Theme pack spec](../content_theme_packs.md), `adventure`, `pvp`, `expedition`, `siege`, `data`, `lang` |
| P2 | Add deck archetype reward packages | Offer bundled rewards that support an archetype, such as sacrifice economy, poison control, flying pressure, token swarm, or burning tempo. | `adventure`, `card`, `inventory`, `lang`, `balance` |
| P2 | Add overworld mini-boss encounters | Add smaller non-final boss fights such as Evoker Captain, Elder Guardian, or Ravager Brute to break up normal battle pacing before major bosses. | `battle`, `adventure`, `world`, `card`, `lang` |
| P3 | Add optional challenge modifiers for runs | Let players start a run with one visible challenge, such as fewer rewards, stronger elites, cursed deck start, or higher gold payout. | `adventure`, `settings`, `inventory`, `lang` |
| P3 | Draft campaign / story mode | Add a more scripted PvE mode that walks players through biomes, unlocks story chapters, and ends with liberating the End. | `campaign`, `adventure`, `battle`, `codex`, `audio`, `lang`, `docs` |
| P3 | Extract non-behavioral helpers from BattleArenaManager | Reduce future feature risk by moving labels, battle tools, and boss visual helpers out of the largest file without changing rules. | `world` |

