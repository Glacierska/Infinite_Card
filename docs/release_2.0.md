# Infinite Card 2.0

Infinite Card 2.0 is the formal Chaos Codex release for Minecraft 1.20.1 Fabric.

## Release focus

The release completes the current card-instance progression loop. Adventure cards retain their source, finish, wax seal, and collection identity while moving through Disorder, Transgression I, and Transgression II. Transgression I can be promoted with one other Transgression I card as the sacrifice. Each gained level is resolved independently, adding or upgrading a boundary trait; level-IV traits leave the upgrade pool. Transgression II uses `I 10% / II 40% / III 25% / IV 25%`.

Boundary traits now show their own Roman-numeral levels and current-level effects. Hover details use pink trait names and gray effect text. The aggregate coefficient is no longer shown as a separate UI value.

## Combat and ritual changes

- Dissonance selects one same-type secondary trait after each action. Only that trait is shown overhead.
- Disorder selects three distinct legal traits after each owning-side action and displays them vertically in bright yellow.
- Attack growth is excluded from Disorder candidates, and health growth is excluded when a creature has no valid next form.
- Temporary traits no longer also apply matching poison, wither, mire, burning, curse, or other vanilla debuffs.
- Ritual results remain in the ascender slot until the player removes them. Closing and reopening the Chaos Codex preserves the completed result.
- A Transgression I ascender removes the unused second sacrifice slot immediately; empty slots no longer participate in the animation.

## Theme-pack events v2

Village Raid and Swamp Corruption now share one data contract: 8 events per pack, 2 choices per event, and 4 independent exits per choice. Each exit has its own narrative key and effect list, covering pressure, gold, and themed Common/Uncommon/Rare card rewards. Adventure messages use square-bracket prefixes, parenthesized suffixes, and separate orange impact labels.

## Witch's Potion debug game

The debug-only swamp game uses a 3x3 board of nine barrels: 3 poison barrels, 1 antidote, 1 door, and 4 empty barrels. Poison stacks and drains the player's real health once per round under game-owned timing. The antidote clears all poison and grants next-round immunity. Empty barrels do nothing; the door wins the game and acts as the exit. Revealed items rotate upward from inside the barrel, stop two blocks above it for one second, then disappear.

## Mode availability

Adventure and Competitive/PvP are the formal entry points for 2.0. Expedition and Siege remain implemented in source, persistence, and debug boundaries, but are not advertised as playable formal modes.

## Compatibility

- Minecraft `1.20.1`
- Fabric Loader `0.18.4`
- Fabric API `0.92.7+1.20.1`
- Mod version `2.0`

## Release material

- [Changelog](CHANGELOG.md)
- [Chaos System](player_wiki/chaos_system.md)
- [Theme Pack Specification](content_theme_packs.md)
- [2.0 screenshot checklist](../assets/release_records/2.0/screenshots/README.md)

The current screenshot checklist contains the approved `08_chaos_sigils_overview.png` overview. Additional gameplay screenshots require real-client capture and review before publication.
