extends "ZZ_SPECIAL_BRAIN"

## The leaper: crouches somewhere nobody is looking, then jumps from up to twenty metres and pins
## whoever it lands on until somebody shoves it off or kills it.
##
## [codeblock]
## approach   crouch-run to a hidden spot pounce_min..pounce_max from the victim
## wait       crouched, coiled: until the victim looks away or the team is busy
## pounce     a ballistic leap at where the victim will be; anybody it passes within a
##            metre and a bit of on the way is who it lands on
## recover    missed: a second on the ground, then it tries again
## [/codeblock]
##
## [b]It prefers a victim facing away[/b], because a pounce seen coming is a pounce shoved out of
## the air, and [b]it prefers height[/b]: from a roof a pounce comes down onto the team rather
## than across the street at them.

const RECOVER := &"recover"

## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"leaper"
var _launched_at: float = 0.0


## Held by a player: the ability key leaps along where they face (pounce_max at most, 12 m a
## default), the same flight, catch and recovery the AI's pounce has.
func _driven_special(delta: float, pressed: int) -> bool:
	return mind().mutant_driven(self, delta, pressed)  # perf-lint: allow dynamic_call a native class reached by name


func pin_released(released: StringName, why: StringName) -> void:
	super(released, why)
	go(RECOVER)
