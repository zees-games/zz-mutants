extends "ZZ_SPECIAL_BRAIN"

## The oil monster: slides on its own goo and leaves a trail of it that hurts and slows whoever stands in it,
## spits black goo that hurts, blinds the screen and leaves a puddle, and mauls what it reaches.
##
## [b]It never breaks off.[/b] It is a wall of hazard, not a sniper: it presses the team, spitting whenever the
## spit is ready and the line is clear, and the trail is why standing still near it is a mistake. A downed
## survivor under the health threshold is eaten (pin kind eat); damage to the monster breaks it off.

const EAT := &"eat"

## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"oil_monster"
var _spit_at: float = INF
var _eat_victim: StringName = &""
var _eat_taken: float = 0.0
var _eat_at: float = 0.0


func _build() -> void:
	super()
	var h := horde()

	if h != null:
		h.call(&"configure_goo", npc.def.meta)


## Damage it takes while eating counts toward breaking the meal off.
func damaged(amount: float, by: StringName) -> void:
	super(amount, by)

	if state == EAT:
		_eat_taken += amount


func _npc_died(by: StringName) -> void:
	super(by)
	var h := horde()

	if h != null:
		h.call(&"end_goo_trail", npc)


## The hold broke off (interrupted, or the victim died): back to chasing after a pause.
func pin_released(_victim: StringName, why: StringName) -> void:
	if state == EAT:
		_end_eat(tune(&"eat_cooldown", 4.0) if why != &"shoved" else 3.0)
		return

	super(_victim, why)


func _end_eat(cooldown: float) -> void:
	_eat_victim = &""
	_eat_taken = 0.0
	cool_down(cooldown)
	go(APPROACH)


## State for the console and the probes.
func status() -> Dictionary:
	return {"state": String(state), "spitting": _spit_at != INF, "eating": String(_eat_victim), "eat_damage": _eat_taken}
