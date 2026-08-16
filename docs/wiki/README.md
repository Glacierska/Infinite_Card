# Infinite Card Wiki

This wiki is the working memory for Infinite Card. It is written for two audiences:

- Humans who need to understand what the mod currently does.
- AI coding agents that need a reliable map before editing.

## Current Identity

Infinite Card is a Minecraft 1.20.1 Fabric mod that turns card combat into an in-world board game. The current main mode is a roguelike PvE run, but the long-term direction is a reusable card battle framework that can support PvE dungeons, PvP rooms, events, balance telemetry, and server play.

The project should be maintained as a set of reusable systems rather than a single hard-coded roguelike:

```text
Cards and sigils
-> battle rules
-> world board presentation
-> run/adventure flow
-> almanac, warehouse, card packs, audio, settings
-> future PvP and progression
```

## Wiki Index

- [Project Map](project_map.md) explains source packages, hotspots, resources, and the safest places to edit.
- [Game Design Snapshot](game_design.md) records the current gameplay model, bosses, themes, items, and known design direction.
- [PvE Parallel Storyline System](../pve_storyline_system.md) records the adopted run-level story layer and the first Village Raid event pack.
- [Development Tasks](development_tasks.md) is the living task board for future work.
- [Vibe Coding Playbook](vibe_coding_playbook.md) gives feature recipes, verification commands, and risk rules for AI-assisted development.
- [Siege Mode](../siege_mode.md) is the adopted P0-07 concept and implementation contract for the fourth mode.

## Maintenance Rules

- Update the wiki whenever a system-level feature is added, renamed, or intentionally abandoned.
- Keep `development_tasks.md` honest: move completed items into the done section or rewrite them into the next concrete task.
- Prefer writing new balancing intent in `balance/*.csv`, `docs/mob_card_deck.md`, or the balance simulation docs, then link it from the wiki.
- Do not document `build/` or `run/` generated files as source of truth.
- If a feature touches battle rules and world visuals, document both sides. Most bugs in this project come from those two layers drifting apart.

## Fast Start For A New Coding Session

1. Read [Project Map](project_map.md).
2. Read the relevant section of [Game Design Snapshot](game_design.md).
3. Pick exactly one item from [Development Tasks](development_tasks.md).
4. Follow the matching recipe in [Vibe Coding Playbook](vibe_coding_playbook.md).
5. Run `compileJava` before handing the change back.
