extends CharacterBody3D
@export var move_speed := 4.2
@export var run_speed := 6.5
@export var jump_velocity := 4.8
var gravity := 18.0
var move_input := Vector2.ZERO
var running := false
var jump_requested := false

func _ready() -> void:
	var collider := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.38
	capsule.height = 1.8
	collider.shape = capsule
	collider.position.y = 0.9
	add_child(collider)
	var pivot := Node3D.new()
	pivot.position = Vector3(0,1.5,0)
	add_child(pivot)
	var camera := Camera3D.new()
	camera.position = Vector3(0,0,5.8)
	camera.current = true
	camera.fov = 72
	pivot.add_child(camera)
	var body_mesh := MeshInstance3D.new()
	var body := CapsuleMesh.new()
	body.radius = 0.36
	body.height = 1.55
	body_mesh.mesh = body
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color("#303b49")
	body_mesh.material_override = mat
	body_mesh.position.y = 0.9
	add_child(body_mesh)

func _physics_process(delta: float) -> void:
	var axis := move_input.limit_length()
	var dir := (global_transform.basis.x*axis.x-global_transform.basis.z*axis.y).normalized()
	var speed := run_speed if running else move_speed
	velocity.x = dir.x*speed
	velocity.z = dir.z*speed
	if not is_on_floor():
		velocity.y -= gravity*delta
	elif jump_requested:
		velocity.y = jump_velocity
	jump_requested = false
	move_and_slide()

func set_move(v: Vector2) -> void:
	move_input = v
