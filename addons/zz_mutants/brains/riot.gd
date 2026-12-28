extends "ZZ_SPECIAL_BRAIN"

## The riot zombie: a common in riot gear, walking at the team behind its shield and clubbing
## whoever is in front. The shield is a hitbox of its own in front of it
## (`ZzHorde._register_combat`, `shield` in its meta), so shots from the front mostly stop there.
##
## [b]It keeps the shield between it and the guns.[/b] It turns to face whoever is shooting it,
## not only whoever it is after, so a team has to split its fire or shove it round (a shove
## staggers it like a common, and a staggered riot zombie shows its back). It does not retreat:
## gear like that does not run.

## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"riot"
var _shooter: StringName = &""
var _shot_at: float = -INF


func damaged(amount: float, by: StringName) -> void:
	super(amount, by)
	if by != &"":
		_shooter = by
		_shot_at = now()
