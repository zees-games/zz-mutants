extends "ZZ_VIEW_PARENT"

## The Parasite Host as drawn: "Scary Monster" by Bekalo Animations (CC BY 4.0), a Mixamo-rigged model whose one clip
## is a bind pose. Its idle, walk, run, attack, hit and death are posed by gs-sim, from a phase and the
## state, so there is no clip file to keep in step with the model. `ZZ_VIEW_PARENT` and `ZZ_PACK_DIR` are filled in
## by the game's ZzPackViews. Needs no game class: it draws on the zombie view's seams (build, present, flinch, die).

const MODEL := "ZZ_PACK_DIR/monsters/parasite_host.glb"
const HEIGHT := 2.25
## gs-sim draws the frame: speed, clip or pose, flinch and death.
var native_pose: RefCounted = ClassDB.instantiate(&"GSSimPackView")


func build(p_kind: StringName, p_variant: int) -> void:
	if _model != null:
		return

	kind = p_kind
	variant = p_variant
	body_id = &"parasite_host"
	_look = look_for(&"common", 0)
	var scene := _load_model()

	if scene == null:
		_model = _capsule()
		add_child(_model)
		return

	_model = scene.instantiate() as Node3D
	add_child(_model)
	_skeleton = _model.find_children("*", "Skeleton3D", true, false).front() as Skeleton3D
	_mesh = _model.find_children("*", "MeshInstance3D", true, false).front() as MeshInstance3D

	var ours := _model.find_children("*", "AnimationPlayer", true, false)
	for player: Node in ours:
		player.queue_free()

	native_pose.call(&"bind", self, body_id, _model, _skeleton, null, null, _fit())  # perf-lint: allow dynamic_call a native class reached by name

	for m: Node in _model.find_children("*", "MeshInstance3D", true, false):
		(m as MeshInstance3D).visibility_range_end = lod.draw_until if lod != null else 120.0


## The model from the pack at runtime (a glb needs no import to load, so a mounted pack draws too).
func _load_model() -> PackedScene:
	var path := MODEL
	if ResourceLoader.exists(path):
		return load(path) as PackedScene

	var doc := GLTFDocument.new()
	var state := GLTFState.new()
	if doc.append_from_file(path, state) != OK:
		return null

	var root := doc.generate_scene(state)
	if root == null:
		return null

	var packed := PackedScene.new()
	_own(root, root)
	var packed_ok := packed.pack(root) == OK
	root.free()
	return packed if packed_ok else null


func _own(node: Node, root: Node) -> void:
	for c in node.get_children():
		c.owner = root
		_own(c, root)


## Scales the model to [constant HEIGHT] and stands its feet on the origin; the source faces +Z, this family -Z.
## Returns how far that raised it.
func _fit() -> float:
	var box := _model.global_transform.affine_inverse() * _mesh.global_transform * _mesh.get_aabb()
	var rate := HEIGHT / maxf(box.size.y, 0.001)
	_model.basis = Basis(Vector3.UP, PI).scaled(Vector3.ONE * rate)
	var lift := -box.position.y * rate
	_model.position = Vector3(0.0, lift, 0.0)
	return lift


func present(delta: float, anim: int, _flags: int) -> void:
	native_pose.call(&"present", delta, anim)  # perf-lint: allow dynamic_call a native class reached by name


func flinch(_from_side: float = 1.0, _head := false, _region := 2) -> void:
	native_pose.call(&"flinch")  # perf-lint: allow dynamic_call a native class reached by name


func set_fade(_alpha: float) -> void:
	pass


func fade() -> float:
	return 1.0


func die(_reaction: StringName, _push: Vector3, _seed: int) -> void:
	native_pose.call(&"die")  # perf-lint: allow dynamic_call a native class reached by name


## It has no limbs to cut: a hit reads as a flinch and the body stays whole.
func sever_limb(_limb: StringName, _d: Dictionary, _impulse: Vector3) -> Vector3:
	return global_position + Vector3(0.0, 1.2, 0.0)


func stump_limb(_limb: StringName, _d: Dictionary) -> Vector3:
	return global_position + Vector3(0.0, 1.2, 0.0)


func restore_limbs() -> void:
	native_pose.call(&"restore")  # perf-lint: allow dynamic_call a native class reached by name
