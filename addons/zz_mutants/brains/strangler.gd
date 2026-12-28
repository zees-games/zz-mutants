extends "ZZ_SPECIAL_BRAIN"

## The strangler: from cover across a street, a tongue round the last survivor in the line, who
## is dragged away from the rest and choked until somebody shoves them free or kills it.
##
## [codeblock]
## approach   to a spot in tongue range that the victim can see and the rest of the team
##            preferably cannot
## aim        a moment's stillness, which is the tell
## tongue     the tongue in flight (range / tongue_speed); it holds if the line is still clear
## pull       the victim dragged to it, then choked
## relocate   tongue broken: it moves somewhere else before it tries again
## [/codeblock]
##
## [b]It wants the one at the back[/b], which is the one the rest of the team is not looking
## at, and it wants to be out of the team's sight while still in the victim's. Once it has
## pulled it keeps its distance from the others: a strangler that held its ground while the team
## walked up and shoved their friend free would be a strangler nobody feared.

const RELOCATE := &"relocate"

## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"strangler"
var _tongue_hits_at: float = INF
var _line_lost_since: float = -1.0


func pin_released(released: StringName, why: StringName) -> void:
	super(released, why)
	cool_down(tune(&"tongue_cooldown", 15.0))
	_line_lost_since = -1.0
	go(RELOCATE)
