extends "ZZ_VIEW_PARENT"

## The oil monster as drawn: its own baked model and clips (slide, mouth_open for the spit, bite, flinch, die),
## with a dark glossy material and goo drips. It keeps the zombie view's seams (build, present, flinch, die) so the
## world view treats it like any zombie. The mouth faces +Z in the file; this family's forward is -Z, so it is turned by PI.

const MODEL := "ZZ_PACK_DIR/zombies/zombie_oil_monster.glb"
const MODEL_LOD1 := "ZZ_PACK_DIR/zombies/zombie_oil_monster_lod1.glb"
const OIL_MONSTER_CREDITS := "Scary, Lovcraftian, Toothy, Oil-monster by lealeelu (CC-BY 4.0), modified; teeth: Tooth and spike collection by mStuff (CC0)"
const OIL_CLIPS: Array[StringName] = [&"idle", &"slide", &"mouth_open", &"bite", &"grab", &"lift", &"swallow", &"flinch", &"die"]
const ONE_SHOTS: Array[StringName] = [&"mouth_open", &"bite", &"flinch", &"die"]

## gs-sim draws the frame: speed, clip or pose, flinch and death.
var native_pose: RefCounted = ClassDB.instantiate(&"GSSimPackView")


func build(p_kind: StringName, p_variant: int) -> void:
	if _model != null:
		return

	kind = p_kind
	variant = p_variant
	body_id = &"oil_monster"
	_look = look_for(&"common", 0)
	var scene := _scene(MODEL)

	if scene == null:
		_model = _capsule()
		add_child(_model)
		return

	_model = scene.instantiate() as Node3D
	_model.basis = Basis(Vector3.UP, PI)
	add_child(_model)
	_skeleton = _model.find_children("*", "Skeleton3D", true, false).front() as Skeleton3D
	_anim = _model.find_child("AnimationPlayer", true, false) as AnimationPlayer
	_anim.callback_mode_process = AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_MANUAL

	for m: Node in _model.find_children("*", "MeshInstance3D", true, false):
		(m as MeshInstance3D).visibility_range_end = lod.draw_until if lod != null else 120.0

	_mesh = _model.find_children("*", "MeshInstance3D", true, false).front() as MeshInstance3D
	_play(&"idle", 1.0)
	native_pose.call(&"bind", self, body_id, _model, _skeleton, _anim, null, 0.0)  # perf-lint: allow dynamic_call a native class reached by name


func _qualified(clip: StringName) -> StringName:
	return clip


func present(delta: float, anim: int, _flags: int) -> void:
	native_pose.call(&"present", delta, anim)  # perf-lint: allow dynamic_call a native class reached by name


func flinch(_from_side: float = 1.0, _head := false, _region := 2) -> void:
	native_pose.call(&"flinch")  # perf-lint: allow dynamic_call a native class reached by name


func die(_reaction: StringName, _push: Vector3, _seed: int) -> void:
	native_pose.call(&"die")  # perf-lint: allow dynamic_call a native class reached by name


func set_fade(_alpha: float) -> void:
	pass


func fade() -> float:
	return 1.0


func sever_limb(_limb: StringName, _d: Dictionary, _impulse: Vector3) -> Vector3:
	return Vector3.INF


func stump_limb(_limb: StringName, _d: Dictionary) -> Vector3:
	return Vector3.INF
