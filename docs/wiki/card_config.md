# Card Config

Card balance data is now loaded from JSON instead of being edited directly in Java constants.

## Files

- Bundled default config: `src/main/resources/data/infinite_card/cards.json`
- External override config: `config/infinite_card/cards.json`
- Dev `runClient` override path: `run/config/infinite_card/cards.json`
- Offline editor: `docs/card_deck_editor.html`
- Balance dashboard export path: configured in `/cards`, defaulting to `src/main/resources/data/infinite_card/cards.json`
- Balance dashboard history notes: stored beside history snapshots in `.history-notes.json`

## Runtime Loading

At startup, Infinite Card tries to load `config/infinite_card/cards.json` first.
If that file is missing or invalid, the mod falls back to the bundled default resource.

Tools can force a specific config file with `-Dinfinite_card.cardsConfig=<path>`. The balance dashboard uses this for every analysis run, so after exporting from `/cards`, the next analysis run reads the current exported `cards.json` without restarting the dashboard.

The Java card constants still define card IDs and safe fallback values, but normal balance edits should happen in `cards.json`.

The `/cards` dashboard page can record, load, delete, and annotate history snapshots. Deleting a snapshot also removes its note entry.

## Config Shape

```json
{
  "schemaVersion": 1,
  "sigils": [
    {
      "sigil": "EXPLODE_ON_DEATH",
      "description": "Triggers death explosion."
    }
  ],
  "cards": [
    {
      "id": "zombie",
      "type": "CREATURE",
      "cost": {
        "materials": 2,
        "sacrifices": 0
      },
      "attack": 1,
      "health": 2,
      "rarity": "COMMON",
      "tribes": ["PLAINS"],
      "sigils": [],
      "role": "Basic body"
    }
  ]
}
```

## Editor Workflow

1. Open `docs/card_deck_editor.html` in a browser.
2. Import `cards.json`.
3. Edit creature cards, item cards, tribes, sigils, and descriptions.
4. Export JSON.
5. For packaged defaults, replace `src/main/resources/data/infinite_card/cards.json`.
6. For local testing overrides, put the exported file at `run/config/infinite_card/cards.json`.

The editor no longer imports or exports `docs/mob_card_deck.md`.
