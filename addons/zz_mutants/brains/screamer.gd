extends "ZZ_SPECIAL_BRAIN"

## The screamer: keeps its distance, and when it has somebody in sight it stops, throws its head
## back and screams. Every common in earshot wakes, and a mob comes for whoever it saw.
##
## [codeblock]
## approach   to a spot scream_min..scream_range from the victim, in sight of them
## scream     stands still for scream_seconds; half way, the horde hears it
## retreat    then breaks line of sight and comes back for the next one
## [/codeblock]
##
## [b]It is a target, not a fight.[/b] Ninety health and no ability that hurts anybody: the
## scream is the attack, and a team that shoots it before it finishes has stopped the mob. So it
## screams from as far off as it can still be seen (a scream from behind a wall is a scream
## nobody knew to stop), and it does not wait for a good moment the way the others do: the mob
## IS the moment.


## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"screamer"
var _heard: bool = false
