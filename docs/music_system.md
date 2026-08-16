# Infinite Card Music System

This document tracks BGM assets, routing rules, dormant tracks, and future audio
work. Keep it updated whenever a track is added, removed, or promoted into
runtime use.

## Project Structure

- `assets/generated_audio/`: canonical WAV sources and temporary preview exports.
- `tools/generate_*.py`: deterministic WAV generators for each authored track.
- `src/main/resources/assets/infinite_card/sounds/bgm/`: runtime OGG loops.
- `src/main/resources/assets/infinite_card/sounds/cue/`: runtime OGG short cues.
- `src/main/resources/assets/infinite_card/sounds.json`: Minecraft sound event declarations.
- `src/main/java/org/max/infinite_card/InfiniteCardSounds.java`: Java sound event registry.
- `src/main/java/org/max/infinite_card/audio/InfiniteCardMusicManager.java`: music state, routing, and delayed map playback.
- `src/main/java/org/max/infinite_card/world/BattleArenaManager.java`: battle lifecycle hooks that request music state changes.

## Active Tracks

| Event | Sound event | Runtime file | Source WAV |
| --- | --- | --- | --- |
| Map state | `bgm.map_loop` | `bgm/map_loop.ogg` | `assets/generated_audio/map_loop.wav` |
| Default battle | `bgm.battle_default_loop` | `bgm/battle_default_loop.ogg` | `assets/generated_audio/battle_default_loop.wav` |
| Elite battle | `bgm.elite_default_loop` | `bgm/elite_default_loop.ogg` | `assets/generated_audio/elite_default_loop.wav` |
| Victory cue | `cue.victory` | `cue/victory_cue.ogg` | `assets/generated_audio/victory_cue.wav` |
| Defeat cue | `cue.defeat` | `cue/defeat_cue.ogg` | `assets/generated_audio/defeat_cue.wav` |

## Dormant Tracks

| Candidate | Sound event | Runtime file | Source WAV | Status |
| --- | --- | --- | --- | --- |
| Nether fortress battle | `bgm.nether_fortress_elite` | `bgm/nether_fortress_elite.ogg` | `assets/generated_audio/nether_fortress_elite.wav` | Packaged but not routed. Enable after theme-specific music rules are ready. |
| Village raid loop | not registered | not converted | `assets/generated_audio/village_raid_loop.wav` | Preview only. Needs final approval and OGG conversion. |

## Current Routing

- Map state plays `bgm.map_loop`.
- Normal battle themes use `bgm.battle_default_loop`.
- Elite nodes use `bgm.elite_default_loop`.
- Victory plays `cue.victory`, then delays `bgm.map_loop` until the cue finishes.
- Defeat stops battle music and plays `cue.defeat`.
- Theme-specific tracks such as `bgm.nether_fortress_elite` are intentionally dormant.

## Music State

`InfiniteCardMusicManager` owns the active track per player and the scheduled
victory-to-map transition. Current states are:

- `MAP`
- `BATTLE`
- `ELITE`
- `VICTORY_CUE`
- `DEFEAT_CUE`

## Naming Rules

- Runtime loops: `sounds/bgm/<track_name>.ogg`.
- Runtime short cues: `sounds/cue/<cue_name>.ogg`.
- Source WAVs: `assets/generated_audio/<same_base_name>.wav`.
- Sound events: `bgm.<track_name>` or `cue.<cue_name_without_suffix>`.
- Avoid version suffixes in committed runtime assets. Keep version words only during local audition.

## Backlog

- Add fade-out and fade-in behavior instead of hard `StopSoundS2CPacket` cuts.
- Add explicit priority rules so cues can preempt loops without accidental restarts.
- Add cue ducking so victory/defeat cues are never masked by active music.
- Promote `village_raid_loop` after audition, then route `VILLAGE_RAID` battles to it.
- Produce and route `cave_loop`, `swamp_loop`, `desert_temple_loop`, `ancient_city_loop`, and `end_loop`.
- Decide when to wake theme-specific loops: all matching themes, only elite variants, or only handcrafted future rooms.
- Add debug commands for each registered track, not only theme names.
- Add a resource sanity command/log that warns when a sound event is registered but its OGG is missing.
- Add a manual QA checklist for loop seams, perceived volume, restart timing, and victory-to-map timing.

