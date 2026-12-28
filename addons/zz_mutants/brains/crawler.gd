extends "ZZ_SPECIAL_BRAIN"

## The crawler: a body with no legs, dragging itself along the ground. It goes for whoever is not
## looking, and when it reaches an ankle it holds on.
##
## [codeblock]
## approach   crawl to the victim, from behind when it can
## lunge      the last metre and a half, fast
## grab       holds the victim where they stand and gnaws (pin kind `grab`)
## [/codeblock]
##
## [b]A grab is a pin the victim can fight.[/b] They cannot walk, but they can shoot it, which
## no other pin allows: it is a crawler, and the genre's worst thing about one is that it was
## under your feet. A friend's shove frees them as from any pin. It is slow and low (its
## hitboxes are 0.75 m tall), so the counter is looking down, which a team running from a mob
## does not do.

const RECOVER := &"recover"


## Which act GameSpice Sim plays for this brain. A subclass that writes its own thinking sets it to `&""`.
var native_act: StringName = &"crawler"


func pin_released(released: StringName, why: StringName) -> void:
	super(released, why)
	cool_down(tune(&"grab_cooldown", 6.0) if why == &"shoved" else 2.0)
	go(RECOVER)


func _on_staggered(_direction: Vector3) -> void:
	go(RECOVER)
