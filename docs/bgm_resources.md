# Infinite Card BGM

Runtime OGG files live in `src/main/resources/assets/infinite_card/sounds/`:

- `bgm/map_loop.ogg`
- `bgm/battle_default_loop.ogg`
- `bgm/elite_default_loop.ogg`
- `bgm/nether_fortress_elite.ogg` dormant, kept for future theme-specific routing
- `cue/victory_cue.ogg`
- `cue/defeat_cue.ogg`

The matching generated WAV sources live in `assets/generated_audio/` with the same base names. Convert WAV to OGG, then place the result in the matching `bgm/` or `cue/` folder.

Active routing:

- `bgm.map_loop`: roguelike map state
- `bgm.battle_default_loop`: regular battle themes
- `bgm.elite_default_loop`: elite nodes
- `cue.victory`: battle/run victory
- `cue.defeat`: battle defeat

Dormant routing:

- `bgm.nether_fortress_elite`: registered and packaged, but not currently selected by `BattleArenaManager`; enable it later when theme-specific music rules are ready.

Use `/ic arena bgm nether_fortress`, `/ic arena bgm plains`, `/ic arena bgm map`, `/ic arena bgm victory`, or `/ic arena bgm stop` in game to test current routes.

Minecraft streams longer music files when `"stream": true` is set.

