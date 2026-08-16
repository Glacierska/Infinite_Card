# Card Inspect System

This document records the accepted first-pass design for the in-game card inspection UI.

## Goal

The handheld card model is optimized for quick recognition in the world. The inspect screen is the readable, detailed view used when the player wants to understand a card's exact cost, stats, sigils, categories, and theme tags.

## Accepted Layout

```text
+------------------------------------------------+
| Card Name                           RARITY     |
+-------------------------+----------------------+
|                         | Cost                 |
|       Large card art    | Material / Sacrifice |
|       128x192           |                      |
|                         | Stats                |
|                         | Attack / Health
+-------------------------+                      |
| Short flavor / role     | Sigils               |
|                         | Icon + name + summary|
|                         |                      |
|                         | Theme                |
|                         | Tribe tags           |
+-------------------------+----------------------+
```

The left side is visual. The right side is factual. Long sigil text is not drawn onto the card art itself.

## Accepted Entry Points

| Entry | First-pass behavior |
| --- | --- |
| Held card middle click | Opens the selected card in the inspect screen. |
| Reward choice middle click | Same as held card because reward choices are card stacks in the hotbar. Right click still chooses the reward. |
| Card pool chest GUI left click | Opens the clicked card in the inspect screen instead of moving it. |
| Card pool chest GUI right click | Same as left click. |
| Codex card click | Deferred. |
| Battle board unit click | Deferred. |

## Data Sources

| Data | Source |
| --- | --- |
| Card id | `CardStackData.CARD_ID_KEY` on the item stack. |
| Card definition | `BuiltinCards.find(cardId)`. |
| Card name | `InfiniteCardTexts.cardName(language, card.id())`. |
| Type and rarity | `InfiniteCardTexts.typeName(...)`, `InfiniteCardTexts.rarityName(...)`. |
| Sigil name and summary | `InfiniteCardTexts.sigilName(...)`, `InfiniteCardTexts.sigilSummary(...)`. |
| Sigil categories | `SigilRegistry.categories(sigil)`. |
| Tribe tags | `InfiniteCardTexts.tribeName(...)`. |
| Large card image | `assets/infinite_card/textures/gui/cards/{card_id}.png`, copied from the 128x192 generated card art. |
| Held item model | Real `ModItems.CARD` stacks use base-card `CustomModelData` overrides in `models/item/card.json`; generated card models use the card front on `south` so inventory/hand display defaults to the front, and the current mode back on `north`. Wax seals do not create model variants. |
| Wax seal | Stored silently in item NBT as `WarehouseSealedCard` plus normalized `WarehouseSealPlacement`; rendered dynamically only in the inspect screen. |

## Implementation Notes

- The screen is a client-only custom `Screen`, not a book and not a chest UI.
- Card pool stacks should be marked with a read-only inspect NBT marker so normal containers are not affected.
- The card pool screen remains the native chest screen; a client mixin only intercepts clicks on marked card-pool stacks.
- The inspect card preview renders the real card item model, not a flattened GUI texture. Mouse wheel zooms, any mouse-button drag uses one unified quaternion rotation flow, and `R` resets the view. During wax-seal placement, left drag rotates the card, right drag from empty card space moves the seal, and right drag from the seal rotates it through a full 360-degree range. The wheel resizes the hovered seal or zooms the hovered card. Seal preview, saved rendering, hover detection, and drag coordinates all use the same transformed card plane, including depth occlusion when the card is turned over. The preview uses flat GUI lighting to keep brightness stable while rotating. Operation hints are intentionally not drawn in the screen footer to keep the normal inspection panel clean.
- Development-preview item textures still live in `textures/item/test_cards/`, while readable inspect previews live in `textures/gui/cards/`.
- Text should reuse `InfiniteCardTexts`; avoid hardcoded player-facing labels where a key is practical.
