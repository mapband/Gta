extends Node3D

const PLAYER_SCRIPT = preload("res://scripts/player.gd")

func _ready() -> void:
	_build_environment()
	_build_city()
	_spawn_player()
	_spawn_civilians()

func _build_environment() -> void:
	var world := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.65, 0.7, 0.8)
	env.ambient_light_energy = 0.8
	world.environment = env
	add_child(world)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -30, 0)
	sun.light_energy = 1.2
	add_child(sun)

func _box(parent: Node3D, pos: Vector3, size: Vector3, color: Color, solid := true) -> void:
	var body: Node3D
	if solid:
		var static_body := StaticBody3D.new()
		parent.add_child(static_body)
		static_body.position = pos
		body = static_body
	else:
		var mesh_node := Node3D.new()
		parent.add_child(mesh_node)
		mesh_node.position = pos
		body = mesh_node
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	mesh.material_override = material
	body.add_child(mesh)
	if solid:
		var shape_node := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		shape_node.shape = shape
		body.add_child(shape_node)

func _build_city() -> void:
	_box(self, Vector3(0, -0.25, 0), Vector3(180, 0.5, 180), Color(0.18, 0.2, 0.19))
	for i in range(-2, 3):
		_box(self, Vector3(i * 30.0, 0.02, 0), Vector3(9, 0.08, 180), Color(0.12, 0.13, 0.14), false)
		_box(self, Vector3(0, 0.03, i * 30.0), Vector3(180, 0.08, 9), Color(0.12, 0.13, 0.14), false)
	for x in range(-2, 3):
		for z in range(-2, 3):
			var center := Vector3(x * 30.0 + 15.0, 0, z * 30.0 + 15.0)
			var height := 8.0 + float(((x + 3) * 7 + (z + 3) * 11) % 5) * 3.0
			var width := 10.0 + float((x * x + z * z) % 4) * 2.0
			_box(self, center + Vector3(0, height * 0.5, 0), Vector3(width, height, width), Color(0.32 + 0.04 * abs(x), 0.34, 0.38))
	_box(self, Vector3(-45, 4, -45), Vector3(18, 8, 14), Color(0.22, 0.3, 0.42))
	_box(self, Vector3(45, 3, 45), Vector3(20, 6, 18), Color(0.38, 0.25, 0.2))

func _spawn_player() -> void:
	var player := CharacterBody3D.new()
	player.name = "Player"
	player.set_script(PLAYER_SCRIPT)
	player.position = Vector3(0, 2, 0)
	add_child(player)

func _spawn_civilians() -> void:
	for i in range(8):
		var npc := CharacterBody3D.new()
		npc.name = "Civilian_%02d" % i
		npc.position = Vector3(-55.0 + i * 14.0, 1.0, 22.0 if i % 2 == 0 else -22.0)
		var capsule := CapsuleMesh.new()
		capsule.radius = 0.35
		capsule.height = 1.7
		var visual := MeshInstance3D.new()
		visual.mesh = capsule
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color(0.3 + 0.06 * i, 0.42, 0.55)
		visual.material_override = mat
		npc.add_child(visual)
		var shape_node := CollisionShape3D.new()
		var shape := CapsuleShape3D.new()
		shape.radius = 0.35
		shape.height = 1.7
		shape_node.shape = shape
		npc.add_child(shape_node)
		add_child(npc)
