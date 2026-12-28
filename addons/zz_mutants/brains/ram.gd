extends "ZZ_SPECIAL_BRAIN"

## The ram: a charge in a straight line that carries the first survivor it meets and throws the
## rest aside, then beats its catch on the floor until it is killed. Nothing else frees them.
##
## [codeblock]
## approach   to somewhere with a clear, straight, walkable line to the victim
## wind-up    a roar and a lowered shoulder: half a second to get out of the way
## charge     straight, at charge_speed, for charge_seconds or until it hits a wall
## pummel     the catch on the floor, beaten
## [/codeblock]
##
## [b]Committed, which is its weakness.[/b] The direction is fixed when the charge starts; it
## does not steer. A survivor who sidesteps the wind-up watches it run past into a wall, and the
## ram that hit the wall stands stunned for a second. It likes a victim lined up with others
## behind them, because everybody near the line goes flying.

const CHARGE := &"charge"

## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"ram"
var _direction: Vector3 = Vector3.FORWARD
var _charge_from: Vector3 = Vector3.ZERO
var _last_at: Vector3 = Vector3.ZERO
var _knocked: Array[StringName] = []


func stagger(direction: Vector3, seconds: float, strength: float = 4.0) -> void:
	# A charging ram is not shoved; a standing one is, a little.
	if state == CHARGE:
		return

	super(direction, seconds * 0.5, strength * 0.5)


## Held by a player: the ability key winds up and charges the way they face, and the wind-up,
## the charge, the carry and the stun are the AI's own.
func _driven_special(delta: float, pressed: int) -> bool:
	return mind().mutant_driven(self, delta, pressed)  # perf-lint: allow dynamic_call a native class reached by name


func pin_released(released: StringName, why: StringName) -> void:
	super(released, why)
	go(APPROACH)
