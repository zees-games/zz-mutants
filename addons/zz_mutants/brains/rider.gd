extends "ZZ_SPECIAL_BRAIN"

## The rider: small, fast and low, it leaps onto a survivor's head and steers them — away from
## their friends, into the crowd, into the acid, off the edge.
##
## [b]The steering is the attack.[/b] Four damage a second is nothing; being walked away from
## the team, round a corner, into twenty commons, is everything. Each tick it is riding it picks
## a direction from three pulls: away from every other survivor, toward the nearest acid or fire,
## and toward the thickest crowd of commons. The victim fights back with nothing but their
## friends, who have to catch up and shove it off.


## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"rider"
var _leapt_at: float = 0.0


## Held by a player: the ability key leaps along where they face (driven_leap_range, 6 m), and
## whoever it passes close to in the air is ridden; then the player's stick steers them.
func _driven_special(delta: float, pressed: int) -> bool:
	return mind().mutant_driven(self, delta, pressed)  # perf-lint: allow dynamic_call a native class reached by name


func pin_released(released: StringName, why: StringName) -> void:
	super(released, why)
	body().wish = Vector3.ZERO
	cool_down(tune(&"leap_cooldown", 6.0))
	begin_retreat(2.5)
