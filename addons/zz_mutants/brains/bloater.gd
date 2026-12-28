extends "ZZ_SPECIAL_BRAIN"

## The bloater: slow, soft, and the worst thing to let near the team. Its vomit blinds whoever it
## covers and calls every common in earshot to them; so does it bursting, which is why the genre's
## answer is a shove and a step back, not a shotgun at arm's length.
##
## [codeblock]
## lurk     out of sight AHEAD of the team, beside where it will walk: a corner, a doorway
## vomit    once two of them are in its cone (or one, if it is cornered)
## after    it is spent for vomit_cooldown: it backs off, or claws if it cannot
## [/codeblock]
##
## [b]Ambush, not approach.[/b] A bloater that walks at the team is shot at twenty metres and
## bursts harmlessly. One that waits round the corner the team is about to turn, and steps out
## when they are three metres away, is the one that covers all four. So it heads for a hidden
## spot near the victim and then WAITS there until somebody comes in range.
##
## Its burst on death is the game's (`ZzGame.on_zombie_died`), so it happens whatever killed it.


## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"bloater"
var _vomit_at: float = INF
