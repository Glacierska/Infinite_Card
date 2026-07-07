# Infinite Card

Infinite Card is a Minecraft 1.20.1 Fabric mod that turns card combat into an in-world roguelike PvE experience. Players draw cards, place creature cards onto board lanes, sacrifice units, use item cards, trigger sigils, and fight themed enemies and bosses directly inside the Minecraft world.

This repository is the public project page for Infinite Card. The mod is proprietary software; source code and internal development assets are not published here.

## Current Status

Infinite Card is currently in beta. Core card battles, roguelike runs, themed enemy decks, bosses, events, affixes, card pool UI, BGM, and player-facing configuration are implemented, but balance and content are still being refined.

## Requirements

- Minecraft `1.20.1`
- Fabric Loader
- Fabric API
- Java version compatible with Minecraft 1.20.1

## Basic Play

Start a run in-game with:

```mcfunction
/ic run start
```

The mod creates an in-world card battle board. Use barrels, bells, card items, board lanes, and spawned units to play battles. See the player Wiki for full rules, cards, sigils, bosses, events, server config, and recovery commands:

[Player Wiki](docs/player_wiki/README.md)

The short legacy entry page is still available here:

[Quick Player Guide](docs/user_guide.md)

## Screenshots

![Ocean ruins battle board](docs/screenshots/ocean-ruins-battle.png)

![Ghast boss battle](docs/screenshots/ghast-boss-battle.png)

![Crypt battle with affixes](docs/screenshots/crypt-affix-battle.png)

![Current card pool GUI](docs/screenshots/card-pool-gui.png)

![Mob almanac](docs/screenshots/mob-almanac.png)

## Configuration

Server owners and players can configure supported global defaults such as startup behavior, default language, difficulty, and BGM.

[Player Global Config](docs/wiki/player_global_config.md)

## License

Infinite Card is distributed under a proprietary license. You may download, install, play, stream, review, and include unmodified official releases in modpacks under the conditions described in the license.

Redistributing modified versions, extracting assets for other projects, or presenting unofficial derivatives as official versions is not permitted without written permission.

[License](LICENSE.txt)

## Issues And Feedback

Use the project's GitHub Issues page for bug reports and feedback once the public repository is available.
