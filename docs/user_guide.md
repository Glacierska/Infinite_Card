# Infinite Card Player Guide

Infinite Card is a Minecraft 1.20.1 Fabric card-battle mod. It turns battles into an in-world board game: you follow a roguelike route, build a deck, choose events and rewards, then fight enemies on a four-lane battlefield.

This guide is for players and server owners using official releases. It does not describe internal development tools or source-code workflows.

## Requirements

- Minecraft `1.20.1`
- Fabric Loader
- Fabric API
- Infinite Card mod jar

Put the mod jar in the instance or server `mods` folder together with Fabric API.

## Starting A Run

The main player entry point is the run map.

You can start or inspect a run in either of these ways:

- Press `R` to open the Infinite Card run panel.
- Use the hotbar item named `Start Infinite Card Run` or `Infinite Card Run Map`.
- Run `/ic run start` if commands are available.

When a run starts, the mod gives you several Infinite Card hotbar items. These items are locked for the run and are used as the main interface.

## Main Hotbar Items

`Infinite Card Run Map`

Right click to start a new run, inspect the current run, or refresh route choices. During map state, available route nodes appear as selectable hotbar items.

`Infinite Card Settings`

Right click to enter settings mode. From there you can cycle difficulty, toggle BGM, toggle feedback prompts, and exit settings mode.

`Current Card Pool`

Right click the guide/card-pool item to open the current card pool GUI. It shows the deck or battle pool in a compact inventory-style view.

`Mob Almanac`

Right click to open the creature codex. It contains discovered creature, sigil, affix, event, and BGM reference information.

`Abandon Infinite Card Run`

Right click to abandon the current run when you are on the route map.

## Run Flow

A run is made of route nodes. The current implemented node types include:

- `Battle`: normal enemy encounter.
- `Elite`: harder battle with stronger pressure or rewards.
- `Boss`: major themed fight that ends a route segment or run.
- `Event`: two-choice route event.
- `Rest`: recovery or deck improvement stop.
- `Shop`: buy cards or supplies using gold.

When the run is waiting on the map, choose one of the available node items from your hotbar or click an available node in the `R` run panel.

Events, rewards, shops, and rests are also resolved through temporary hotbar choices. Read the item name and lore, then right click the option you want.

## Battle Basics

Battles happen on an in-world board with four lanes.

The basic loop is:

```text
Draw a card
Play creature or item cards
Sacrifice units when needed
End turn with the bell
Enemy units enter from incoming slots and act
Repeat until victory or defeat
```

### Board Areas

`Player lanes`

Green player slots. Play creature cards here.

`Enemy lanes`

Red enemy slots. Enemy units occupy these lanes.

`Incoming`

Enemy preview slots. These show enemies that will enter soon.

`Main Deck` and `Side Deck`

Right click a barrel to draw when the battle asks you to draw. Each turn normally allows one draw choice.

`End Turn`

Right click the bell to end your turn and resolve enemy actions.

## Playing Cards

Card items show their cost, attack, health, rarity, tribe, and sigils.

To play a creature card:

1. Hold the card item.
2. Right click a valid green player lane.
3. If you have enough material and sacrifice cost, the card enters the board.

To use an item or block-style card:

1. Hold the card item.
2. Right click the valid target slot or lane.
3. The card resolves if the current battle state allows it.

If an action fails, the game shows the reason in chat or actionbar.

## Sacrifice

Some cards require sacrifices. During battle, you receive a dedicated sacrifice tool.

To sacrifice:

1. Hold the sacrifice axe.
2. Hit one of your own board units.
3. The unit is removed and sacrifice value becomes available for the turn.

Sacrifice is part of the card cost system. It is not the same as taking damage.

## Pressure, Health, And Defeat

`Pressure` is the run's danger/health pressure value. Enemy hits and route effects can increase pressure. If pressure becomes too high, the run can be lost.

Some events or difficulty settings can change starting pressure for the next battle. Lower pressure means a safer route; higher pressure means less room for mistakes.

## Rewards, Rest, Events, And Shops

After battle or route nodes, the mod creates temporary hotbar choices.

- Reward choices add a card to your run deck.
- Rest choices can provide supplies, recruit cards, or improve the deck depending on the current route state.
- Event choices are labeled as option A or B and show their effect in item lore.
- Shop offers cost gold. Right click an offer to buy it, or use the exit item to leave the shop.

The run returns to the map after the choice is resolved.

## Difficulty And Settings

Use `Infinite Card Settings` from the hotbar to adjust available player settings.

Current difficulty modes:

- `Newcomer`: easier start and safer route pressure.
- `Intern`: baseline experience.
- `Veteran`: harder start and denser pressure.

Server owners can lock some settings through the global config file:

[Player Global Config](wiki/player_global_config.md)

## Language

The default language is configured by the server. Current supported language commands:

```mcfunction
/ic lang
/ic lang zh_cn
/ic lang en_us
```

Changing language refreshes Infinite Card item names and visible text where supported.

## Useful Commands

Most play should use the run panel and hotbar items. These commands are useful for recovery or server management:

```mcfunction
/ic status
/ic enable
/ic disable
/ic restart
/ic run start
/ic run state
/ic run map
/ic run abandon
/ic config path
/ic config reload
```

`/ic restart` clears the current player's Infinite Card runtime state and restores the arena if something gets stuck.

`/ic config reload` reloads the player-facing global config on the server.

## Known Beta Notes

Infinite Card is still in beta. Balance, route content, visual polish, and some UI flows may change between releases.

If a battle or route state becomes stuck, try:

```mcfunction
/ic restart
```

Then start again from the run map or:

```mcfunction
/ic run start
```
