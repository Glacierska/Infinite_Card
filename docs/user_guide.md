# Infinite Card Player Guide

This guide is the public entry point for players and server owners. The detailed GitHub-ready player Wiki lives here:

[Infinite Card 玩家 Wiki](player_wiki/README.md)

## Quick Start

1. Install Minecraft `1.20.1`, Fabric Loader, Fabric API, and the Infinite Card mod jar.
2. Start a world or join a server with the mod installed.
3. Press `R`, use the Infinite Card run-map hotbar item, or run `/ic run start`.
4. In battle, draw from a barrel, play cards into green lanes, use the sacrifice axe when needed, then ring the bell to end your turn.
5. If the run or battle gets stuck, use `/ic restart`.

## Main Wiki Pages

| Page | Contents |
| --- | --- |
| [安装与开始](player_wiki/getting_started.md) | Installation, run start, hotbar items, language, recovery. |
| [路线与局外流程](player_wiki/run_flow.md) | Route map, pressure, difficulty, rewards, rests, events. |
| [战斗规则](player_wiki/battle_rules.md) | Four-lane combat, drawing, costs, sacrifice, incoming, victory. |
| [卡牌、印记与状态](player_wiki/cards_sigils_statuses.md) | Default card pool, all sigils, status effects and interactions. |
| [Boss 机制](player_wiki/bosses.md) | Ghast, Warden, Wither, and Ender Dragon mechanics. |
| [事件与战斗词缀](player_wiki/events_affixes.md) | Route events, conditional branches, battle affixes. |
| [服主配置与命令](player_wiki/server_config_commands.md) | Global config, player permissions, recovery and debug commands. |

## Server Owners

Player-facing global config is documented here:

[Player Global Config](wiki/player_global_config.md)

The default config file is:

```text
config/infinite_card/config.json
```

Important server commands:

```mcfunction
/ic enable
/ic disable
/ic restart
/ic config path
/ic config reload
```

