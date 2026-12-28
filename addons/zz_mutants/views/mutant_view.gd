extends "ZZ_VIEW_PARENT"

## The mutant as drawn: its own rigid-skinned model with idle, walk, run, attack, hit and death clips
## (`zombies/mutant_clips.tres`); jetpack and gun moves are posed by code, with exhaust and sparks where a part is shot off.
## It keeps the zombie view's seams (build, present, flinch, die, the limb cuts) so the world view treats it alike.

const MODEL := "ZZ_PACK_DIR/zombies/zombie_mutant.glb"
const MUTANT_CREDITS := "Buff Mutant 2.0 by Zeldrix (CC-BY 4.0), modified"
const MUTANT_CLIPS := "ZZ_PACK_DIR/zombies/mutant_clips.tres"
const PARTS: Array[StringName] = [&"gunL", &"gunR", &"pack"]
## Where the exhaust sits on the back, in the view's own space (forward is -Z).
const EXHAUST := Vector3(0.0, 1.5, 0.55)

var _thruster: GSFxThruster = null
var _stump_fx: Dictionary = {}
var _player: AnimationPlayer = null
## gs-sim draws the frame: speed, clip or pose, flinch and death.
var native_pose: RefCounted = ClassDB.instantiate(&"GSSimPackView")


func build(p_kind: StringName, p_variant: int) -> void:
	if _model != null:
		return

	kind = p_kind
	variant = p_variant
	body_id = &"mutant"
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
	_mesh = _model.find_children("*", "MeshInstance3D", true, false).front() as MeshInstance3D

	for m: Node in _model.find_children("*", "MeshInstance3D", true, false):
		(m as MeshInstance3D).visibility_range_end = lod.draw_until if lod != null else 120.0
		var skin := StandardMaterial3D.new()
		skin.vertex_color_use_as_albedo = true
		skin.roughness = 0.6
		skin.cull_mode = BaseMaterial3D.CULL_DISABLED
		(m as MeshInstance3D).material_override = skin

	var library := load(MUTANT_CLIPS) as AnimationLibrary

	if library != null:
		_player = AnimationPlayer.new()
		add_child(_player)
		_player.root_node = _player.get_path_to(_model)
		_player.add_animation_library(&"", library)

	_thruster = GSFxThruster.new()
	_thruster.position = EXHAUST
	add_child(_thruster)
	native_pose.call(&"bind", self, body_id, _model, _skeleton, _player, _thruster, 0.0)  # perf-lint: allow dynamic_call a native class reached by name


func present(delta: float, anim: int, _flags: int) -> void:
	native_pose.call(&"present", delta, anim)  # perf-lint: allow dynamic_call a native class reached by name


## The mutant's parts are guns and a pack: a cut sparks (see [method _part_lost]) and does not bleed on the walls.
func _spray_walls(_joint: Vector3, _impulse: Vector3) -> void:
	pass


func flinch(_from_side: float = 1.0, _head := false, _region := 2) -> void:
	native_pose.call(&"flinch")  # perf-lint: allow dynamic_call a native class reached by name


func set_fade(_alpha: float) -> void:
	pass


func fade() -> float:
	return 1.0


func die(_reaction: StringName, _push: Vector3, _seed: int) -> void:
	native_pose.call(&"die")  # perf-lint: allow dynamic_call a native class reached by name


func sever_limb(limb: StringName, d: Dictionary, impulse: Vector3) -> Vector3:
	var at := super(limb, d, impulse)
	_part_lost(limb, at)
	return at


func stump_limb(limb: StringName, d: Dictionary) -> Vector3:
	var at := super(limb, d)
	_part_lost(limb, at)
	return at


## Sparks, and for the pack smoke from a failed exhaust; a gun gets a smoking stump of its own.
func _part_lost(limb: StringName, at: Vector3) -> void:
	if _stump_fx.has(limb) or _skeleton == null:
		return

	if limb == &"pack":
		_stump_fx[limb] = _thruster
		_thruster.broken = true
		native_pose.call(&"pack_lost", true)  # perf-lint: allow dynamic_call a native class reached by name
		_thruster.spark()
		return

	var fx := GSFxThruster.new()
	fx.broken = true
	add_child(fx)
	fx.global_position = at if at.is_finite() else global_position + Vector3(0.0, 2.0, 0.0)
	fx.rotation.x = PI
	fx.spark()
	_stump_fx[limb] = fx


func restore_limbs() -> void:
	super()

	for key: StringName in _stump_fx:
		var fx: GSFxThruster = _stump_fx[key]
		if fx != _thruster and is_instance_valid(fx):
			fx.queue_free()

	_stump_fx.clear()
	native_pose.call(&"pack_lost", false)  # perf-lint: allow dynamic_call a native class reached by name
	_thruster.broken = false
