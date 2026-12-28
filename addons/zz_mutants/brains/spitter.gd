extends "ZZ_SPECIAL_BRAIN"

## The spitter: lobs a glob that becomes a spreading pool of acid where it lands, and hurts more
## the longer anybody stands in it. Then it runs.
##
## [b]It spits where people cannot leave.[/b] A survivor who is pinned or down cannot step out of
## the pool, and a teammate kneeling to revive them or shoving their special off has to stand in
## it to do so; that is the spitter's whole game, and its victim scoring says so. Failing that it
## spits into the thickest knot of the team, or at a doorway they are holding.
##
## Spit and run: a spitter that stood and watched its pool would die in it. It breaks line of
## sight after every spit and comes back from somewhere else.


## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"spitter"
var _spit_at: float = INF


## Held by a player: the ability key spits a glob where they look, pitch included, at most
## driven_spit_range (14 m) out; the wind-up turns with them.
func _driven_special(delta: float, pressed: int) -> bool:
	return mind().mutant_driven(self, delta, pressed)  # perf-lint: allow dynamic_call a native class reached by name
