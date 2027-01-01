extends "ZZ_SPECIAL_BRAIN"

## The mutant: a slow, heavy brute with a jetpack and two gravity guns. Each gun on its own either
## zaps a survivor or drags a loose map prop in, holds it and throws it. Hurt or maimed it gets
## angry: airborne, it charges up, dives onto the team and slams the ground.
##
## [b]Its weaknesses are its machinery.[/b] A gun shot off stops (and drops what it holds); the
## jetpack shot out falls it out of the sky and it never flies again. Parts are the body's
## [GSNpcLimbs] (`gunL`, `gunR`, `pack`), so a shot reaches them the way it reaches a limb.
##
## [b]Flight does not follow the navmesh.[/b] The pack flies straight at a goal; GameSpice Sim
## raises the cruise height to clear the highest ground sampled along the way.

const WALK := &"walk"
const FLY := &"fly"
const CHARGE := &"charge"
const Pack := preload("ZZ_PACK_DIR/brains/mutant_pack.gd")


## Local offsets of the gun muzzles from the feet (x is the side, z the front).
const MUZZLE := Vector3(0.8, 2.1, -0.4)

## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"mutant"
var hover := Pack.new()
var _guns: Array[Dictionary] = [{}, {}]
var _flight_until: float = -1.0
var _flight_ready_at: float = 0.0
var _dive_cool_until: float = 0.0
var _target_at: Vector3 = Vector3.ZERO
var _recover_until: float = 0.0
var _angry: bool = false
var _known_parts: int = 0
var _thrown: Array[Dictionary] = []
var _enraged_until: float = 0.0


func _build() -> void:
	super()
	hover.fuel_max = tune(&"fuel", 14.0)
	hover.fuel = hover.fuel_max
	hover.regen_rate = tune(&"fuel_regen", 1.4)
	hover.max_speed = tune(&"fly_speed", 8.0)
	hover.climb_speed = tune(&"climb_speed", 6.0)
	hover.cruise_height = tune(&"cruise_height", 7.0)
	for i in _guns.size():
		_guns[i] = {"mode": &"idle", "prop": null, "ready_at": now() + 1.0 + float(i), "until": 0.0, "beam_at": 0.0}
	go(WALK)


## Takes off now and stays angry for [param seconds] (a tool or test that wants the airborne look).
func take_flight(seconds: float = 30.0) -> void:
	_enraged_until = now() + seconds
	_flight_until = now() + seconds
	_flight_ready_at = 0.0
	hover.fuel = hover.fuel_max
	go(FLY)


## Starts the charge-up and dive now (a tool or test that wants the dive on camera).
func force_dive() -> void:
	_dive_cool_until = 0.0
	go(CHARGE)


## Fires both guns' zap beams at the victim now, past the cooldown and the prop roll.
func zap_now() -> int:
	var h := horde()
	if h == null:
		return 0

	var facts: Dictionary = (h.get(&"_survivors") as Dictionary).get(victim, {})

	if not facts.get("alive", false):
		return 0

	var at: Vector3 = facts["position"]

	for slot in _guns.size():
		h.call(&"beam", &"beam_zap", _muzzle(slot), at + Vector3(0.0, 1.1, 0.0))
	return _guns.size()


# Gravity guns

func _muzzle(slot: int) -> Vector3:
	var b := body()
	var side := MUZZLE.x * (1.0 if slot == 0 else -1.0)
	return b.global_transform * Vector3(side, MUZZLE.y, MUZZLE.z)


## State for the console and the probes.
func status() -> Dictionary:
	return {
		"state": String(state), "angry": _angry, "fuel": snappedf(hover.fuel, 0.1),
		"hover": Pack.State.keys()[hover.state], "parts": _known_parts,
		"guns": [String(_guns[0]["mode"]), String(_guns[1]["mode"])],
	}
