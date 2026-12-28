extends "ZZ_SPECIAL_BRAIN"

## The brute: the boss. It chases whoever hurts it most, throws a slab of concrete at whoever it
## cannot reach, and every swing sends somebody flying.
##
## [b]Who it chases is who it is angry at.[/b] It keeps a grudge per survivor, the damage each
## has done to it decaying over a few seconds, and goes for the biggest — so a team can pass it
## between them, one drawing it while the rest shoot, which is the genre's whole brute fight.
## With no grudge it takes the nearest.
##
## [b]It throws when chasing would fail[/b]: the target is far, or up on something, or the path
## is long. A rock is a wind-up of a second and a half, which is the warning; it leads its target,
## so a survivor who runs in a straight line is hit and one who turns is not.
##
## [b]It cannot be shoved and it does not retreat.[/b] Fire slows its burning, not it.


## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"brute"
var _grudge: Dictionary = {}
var _throw_at: float = INF
var _throw_target: StringName = &""
var _last_hit_survivor: float = 0.0


func _build() -> void:
	super()
	character.view_turn_deg = 300.0
	character.reaction_time = 0.3


func stagger(_direction: Vector3, _seconds: float, _strength: float = 4.0) -> void:
	pass


func damaged(amount: float, by: StringName) -> void:
	super(amount, by)

	if by != &"":
		_grudge[by] = float(_grudge.get(by, 0.0)) + amount


## Held by a player: the ability key winds up a rock (the AI's 1.5 s) and throws it where they
## look when it lets go, pitch included, at most rock_range out. Fire is its swing, as for any body.
func _driven_special(delta: float, pressed: int) -> bool:
	return mind().mutant_driven(self, delta, pressed)  # perf-lint: allow dynamic_call a native class reached by name
