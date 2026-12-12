# Infinite Card

**[玩家 Wiki · Player Wiki](https://glacierska.github.io/Infinite_Card/)**

Infinite Card is a Minecraft 1.20.1 Fabric mod that turns Minecraft creatures
into cards and places card combat inside the world. Build a deck from your
warehouse, place creatures on a four-lane board, sacrifice units, use item
cards, trigger Sigils, and progress through roguelike events, elites, and Boss
battles.

## Current Release Package

`2.0` is the current formal release line. The latest build is `09011401`
(`beta-09011401`). It completes the current Chaos Codex and Adventure/PvE
update line:

- Warehouse-backed Adventure deck profiles with difficulty-specific ordinary
  and Chaos card limits.
- Deterministic depth-based Chaos activation with hidden route rebuilding.
- In-run Awakening and Superposition trials plus recoverable post-run Chaos
  Codex rituals through Transgression I and II.
- Five boundary Sigils: Gray Area, Shabriri's Grape, Transcendent Ascension,
  Zero-Sum Wager, and Life Link, each with its own Roman-numeral level.
- Data-driven Village Raid and Swamp Corruption event packs with eight events,
  two choices per event, and four independently resolved exits per choice.
- Card phase/source inspection, persistent card instances, wax-seal retention,
  and seven independent Chaos-system Sigil icons.

Adventure and Competitive/PvP are the current formal entry points. Expedition
and Siege remain implemented for compatibility and development, but are not
available through normal mode selection in this release.

## Requirements

- Minecraft `1.20.1`
- Fabric Loader `0.18.4`
- Fabric API `0.92.7+1.20.1`
- Infinite Card `2.0`

Install Fabric API and the Infinite Card jar in the instance's `mods` folder.
For multiplayer, install the same versions on the server and clients.

## Start Playing

Start an Adventure run from the in-game mode controls, or use:

```mcfunction
/ic run start
```

The player Wiki covers installation, deck construction, combat, events, Bosses,
Chaos, configuration, and recovery commands:

- [Player Wiki](docs/player_wiki/README.md)
- [Quick Start](docs/player_wiki/getting_started.md)
- [Competitive PvP](docs/player_wiki/competitive.md)
- [Battle Rules](docs/player_wiki/battle_rules.md)
- [Encyclopedia And Almanac](docs/player_wiki/encyclopedia.md)
- [Chaos System](docs/player_wiki/chaos_system.md)
- [Server Configuration And Commands](docs/player_wiki/server_config_commands.md)

## Configuration

Server owners can configure supported defaults such as language, difficulty,
startup behavior, and BGM. See the
[server configuration guide](docs/player_wiki/server_config_commands.md).

## License

Infinite Card is distributed under a proprietary license. You may download,
install, play, stream, review, and include unmodified official releases in
modpacks under the conditions described in the license.

Redistributing modified versions, extracting assets for other projects, or
presenting unofficial derivatives as official versions is not permitted without
written permission.

[License](LICENSE.txt)

## Support

Development support information is available on the [Afdian page](爱发电.md).

## Feedback

Use GitHub Issues for bug reports and feedback. Include the mod version
(`2.0`), Minecraft/Fabric versions, the mode, and the relevant log
excerpt when reporting a problem.
