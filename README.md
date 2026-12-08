Mutants for Zombie Zone, a recommended Workshop pack. It ships the Parasite Host today; the 13 special infected (leaper, strangler, bloater, ram, spitter, rider, brute, sleeper, screamer, crawler, riot, mutant, oil monster) are still built into the game and move here next.

Workshop page: https://moddingcommunity.com/a/156-mutants

## Download / Getting started

This is a content pack for a GameSpice game, not a standalone download. Install [Godot 4.7](https://godotengine.org/download), then let [gs-bootstrap](https://github.com/gamespice-platform/bootstrap) clone the game and link this pack into it:

```bash
git clone https://github.com/gamespice-platform/bootstrap.git
cd gs-bootstrap
./bootstrap.sh
```

A ready-to-play bundle is not available yet; it is planned with the games' next release.

## What's in it

| What | Count | Which |
| --- | --- | --- |
| NPCs (`provides.json`) | 1 | Parasite Host |

## Monsters

| Monster | Model | Licence |
|---|---|---|
| Parasite Host (420 hp, 3.1 speed, 28 damage, brute body) | "Scary Monster" by Bekalo Animations, Sketchfab | CC-BY-4.0, used unchanged and posed by code |

The pack owns its view script (`spawn.view`): the game loads it with the game's own zombie view as parent, and falls back to a built-in body when the pack is absent. See docs/mutant-provider.md and CREDITS.md.

## Status

This repository is still a big work in progress and in active development. A lot already works, but it is not ready for general release or use yet: expect rough edges, crashes and breaking changes. No dates are promised.

- Monsters are added progressively and quality keeps improving; see the quality note above.
- It is meant for games built on GameSpice (see [gs-bootstrap](https://github.com/gamespice-platform/bootstrap)) and is one part of a very large codebase: many addons and many games, which is a big part of why things take time to finish and polish.
- Report problems on the [issue tracker](https://github.com/zees-games/zz-mutants/issues).
