extends "ZZ_ZOMBIE_BRAIN"

## The sleeper: sits crying where the map put her. Leave her alone.
##
## [b]A meter, not a trigger.[/b] Every survivor near her fills it — more the closer they are,
## more if they are running, a lot more if they shoot near her — and it drains when nobody is.
## Full, she screams and goes for whoever filled it most, at a sprint, and one swipe puts them on
## the floor; then she keeps at them. Shooting her is an instant start, unless the shot kills
## her, which is the genre's other answer: one perfectly placed close-range shotgun blast.
##
## The meter is replicated as a flag at half full (`FLAG_STARTLED`), so a client can make her
## crying louder and her eyes brighter: the warning has to be on screen, or this is a trap and
## not a choice.

const SITTING := &"sitting"
const RISING := &"rising"

## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"sleeper"
var meter: float = 0.0
var _blame: Dictionary = {}
var _quarry: StringName = &""
var _quarry_down_at: float = -1.0


func _build() -> void:
	character = GSNpcAiCharacter.preset(&"hard").with_seed(npc.seed if npc != null else 0)
	character.reaction_time = 0.05
	character.view_turn_deg = 900.0
	go(SITTING)


func damaged(amount: float, by: StringName) -> void:
	super(amount, by)

	if state == SITTING or state == RISING:
		_blame[by] = float(_blame.get(by, 0.0)) + 1000.0
		meter = tune(&"startle_seconds", 3.0)


func stagger(_direction: Vector3, _seconds: float, _strength: float = 4.0) -> void:
	pass


func describe() -> Dictionary:
	var out := super.describe()
	out["meter"] = "%.1f" % meter
	out["quarry"] = String(_quarry)
	return out
