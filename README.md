Mutants for Zombie Zone, a recommended Workshop pack: the game's 13 special infected and the Parasite Host. Without the pack the game has the common zombie only, and runs.

![The 14 monsters in the pack: the spawn menu icons, rendered by Zombie Zone](https://raw.githubusercontent.com/zees-games/zz-mutants/main/docs/monsters.png)

Workshop page: https://moddingcommunity.com/a/156-mutants

## Download / Getting started

This is a content pack for a GameSpice game, not a standalone download. Install [Godot 4.7+](https://godotengine.org/download), then let [gs-bootstrap](https://github.com/gamespice-platform/bootstrap) clone the game and link this pack into it:

```bash
git clone https://github.com/gamespice-platform/bootstrap.git
cd bootstrap
./bootstrap.sh
```

A ready-to-play bundle is not available yet; it is planned with the games' next release.

## Monsters

Base values from `addons/zz_mutants/kinds.gd`; the game's difficulty and a server's `cfg/game/game-zombie-zone/npc/*.yml` apply on top.

| Monster | Role | Health | Speed | What it does |
| --- | --- | --- | --- | --- |
| Leaper | special | 250 | 7.4 | waits crouched, then pounces from range and pins |
| Strangler | special | 250 | 4.6 | tongue from cover: drags one survivor away and chokes |
| Bloater | special | 50 | 4.0 | vomit blinds and calls the common infected; bursts |
| Ram | special | 600 | 5.6 | charges, then pummels |
| Spitter | special | 100 | 5.2 | spits a pool of acid |
| Rider | special | 325 | 7.0 | leaps on a survivor and steers them |
| Brute | boss | set by the game | 6.1 | heavy hits and thrown rocks |
| Sleeper | placed | 1000 | 7.8 | harmless until startled, then deadly |
| Screamer | special | 90 | 5.4 | screams in a horde |
| Crawler | special | 150 | 2.6 | low, grabs and holds |
| Riot | special | 260 | 4.4 | shield in front; shoot it from the side or behind |
| Mutant | special | 900 | 2.4 | two gravity guns and a jetpack; dives and slams |
| Oil monster | special | 700 | 3.0 | blinding spit, slowing goo, eats survivors |
| Parasite Host | pack NPC | 420 | 3.1 | long reach and a heavy swing (28 damage) |

The Parasite Host is the pack's one `provides.json` entry. The other 13 are `core` rows of its spawn provider, so the game's director and boxes use them by id. The pack's view scripts are loaded with the game's own zombie view as parent. See [docs/mutant-provider.md](docs/mutant-provider.md) and [CREDITS.md](CREDITS.md).

## Quality and ongoing improvement

The monsters' models, animation and balance are still being improved.

## Documentation

- [`docs/mutant-provider.md`](docs/mutant-provider.md): A mutant pack ships addons/<id>/spawn_provider.gd, scanned by Zombie Zone's ZzPacks, the same file every ZZ monster pack uses.

## Status

- This pack is still a big work in progress and in development. A lot of it works, but it is not ready for general release or use yet.
- [GameSpice](https://gamespice.net) and the games together are now over 1.5 million lines of code as a whole. There is a lot to it, and that is a big part of why things take time.
- It is developed by one person right now, [gamemann](https://github.com/gamemann).
- Expect rough edges, crashes and breaking changes.
- Report problems on the [issue tracker](https://github.com/zees-games/zz-mutants/issues).
