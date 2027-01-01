extends RefCounted

## Zombie Zone Mutants's API level. The rule for bumping it is on [GSAddonApi].
##
## LEVEL rises for anything new a game could call; OLDEST rises to LEVEL when a callable is removed or changes meaning.

# 1: everything before this file existed.
# 2: Gone with the move into GameSpice Sim (needs 1129): `damaged` in the brute, riot, sleeper and oil monster brains,
#    `_driven_special` in the brute, leaper, ram, rider and spitter brains, and `present` and `flinch` in the mutant, oil
#    monster and parasite host views. The game's own methods of those names do the same work.
const LEVEL := 2
const OLDEST := 2
