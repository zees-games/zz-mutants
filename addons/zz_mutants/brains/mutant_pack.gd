extends RefCounted

## The mutant's jetpack: the numbers and state GameSpice Sim's mutant act flies on (it burns and refills the fuel, moves
## the state on and sets the velocity). It does not path: the pack flies straight at its goal.

enum State { GROUNDED, LIFT, CRUISE, HOVER, LAND, DISABLED }

var state: State = State.GROUNDED
var fuel_max: float = 12.0
var fuel: float = 12.0
var burn_rate: float = 1.0
var regen_rate: float = 1.5
var cruise_height: float = 7.0
var max_speed: float = 9.0
var climb_speed: float = 6.0
var descent_speed: float = 5.0
var acceleration: float = 14.0
## Fuel share needed to take off again after landing.
var relight_share: float = 0.6
## Velocity as last flown, smoothed.
var velocity: Vector3 = Vector3.ZERO


## Burns out: it never lights again.
func disable() -> void:
	state = State.DISABLED
	velocity = Vector3.ZERO
