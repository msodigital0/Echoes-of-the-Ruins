extends Node3D
const PLAYER_SCRIPT = preload("res://scripts/player.gd")
const UI_SCRIPT = preload("res://scripts/mobile_ui.gd")
var player: CharacterBody3D
var mirror: Node3D
var gears: Array[Node3D] = []
var gear_lit: Array[bool] = [false, false, false]
var mirror_step := 0
var vault: Node3D
var vault_open := false
var status_text := "مزار میں خوش آمدید۔ شیشہ گھمائیں اور گیئر روشن کریں۔"

func _ready() -> void:
	_make_environment()
	_make_room()
	_make_puzzle()
	player = CharacterBody3D.new()
	player.name = "Player"
	player.set_script(PLAYER_SCRIPT)
	add_child(player)
	player.position = Vector3(0, 0.2, 5)
	var ui := CanvasLayer.new()
	ui.name = "MobileUI"
	ui.set_script(UI_SCRIPT)
	add_child(ui)
	ui.player = player
	ui.main = self

func _process(delta: float) -> void:
	for i in range(gears.size()):
		if gear_lit[i]:
			gears[i].rotate_z(delta * (1.1 + float(i) * 0.2))
	if vault_open and vault.position.x < 5.2:
		vault.position.x = move_toward(vault.position.x, 5.2, delta * 2.0)

func _make_environment() -> void:
	var world := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.22, 0.26, 0.34)
	env.ambient_light_energy = 0.55
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	world.environment = env
	add_child(world)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-52, -28, 0)
	sun.light_energy = 0.45
	add_child(sun)

func _make_room() -> void:
	_box("StoneFloor", Vector3(0,-0.45,0), Vector3(22,0.9,18), Color("#252e39"))
	_box("RearWall", Vector3(0,4,-9), Vector3(22,8,0.8), Color("#202936"))
	_box("LeftWall", Vector3(-11,4,0), Vector3(0.8,8,18), Color("#303944"))
	_box("RightWall", Vector3(11,4,0), Vector3(0.8,8,18), Color("#303944"))
	for x in [-8.0,-5.0,5.0,8.0]:
		_cylinder("AncientPillar", Vector3(x,2.1,-5.8), 0.58,4.2, Color("#454b52"))
		_cylinder("PillarCap", Vector3(x,4.25,-5.8), 0.82,0.35, Color("#62605a"))
	for i in range(9):
		_box("BackMasonry", Vector3(-8.8+i*2.2,0.55,-8.35), Vector3(2,0.9,0.35), Color("#3b4249"))
	var water := _box("CyanWaterfall", Vector3(-9,2.4,-3.2), Vector3(0.08,4.8,4), Color(0.1,0.62,0.82,0.58), self, true)
	water.material_override = _material(Color(0.1,0.62,0.82,0.58), Color("#38BDF8"), 1.4, true)
	for i in range(7):
		var shard := _box("FloatingGlass", Vector3(-6+i*1.55,2.3+sin(float(i))*0.9,-1.5-float(i%3)*1.25), Vector3(0.12,0.9,0.45), Color(0.45,0.83,0.96,0.72), self, true)
		shard.rotation_degrees = Vector3(18,0,22+i*13)
		shard.material_override = _material(Color(0.45,0.83,0.96,0.72), Color("#38BDF8"), 1.2, true)
	_box("VaultFrame", Vector3(0,3,-8.3), Vector3(6.6,6.2,0.9), Color("#514b43"))
	vault = Node3D.new()
	vault.name = "VaultDoor"
	vault.position = Vector3(0,2.7,-7.65)
	add_child(vault)
	_box("DoorLeaf", Vector3.ZERO, Vector3(4.9,5.2,0.42), Color("#343b43"), vault)
	_box("DoorRune", Vector3(0,0,0.25), Vector3(0.16,3.6,0.08), Color("#38BDF8"), vault, true)
	var glow := OmniLight3D.new()
	glow.position = Vector3(0,2.4,-6.5)
	glow.light_color = Color("#38BDF8")
	glow.light_energy = 1.6
	glow.omni_range = 9
	add_child(glow)

func _make_puzzle() -> void:
	_box("EmitterPedestal", Vector3(-5.5,0.6,-3), Vector3(1.4,1.2,1.4), Color("#4c4b47"))
	var emitter := _sphere("CyanEmitter", Vector3(-5.5,1.65,-3), 0.38, Color("#38BDF8"))
	emitter.material_override = _material(Color("#38BDF8"), Color("#38BDF8"), 3)
	var glow := OmniLight3D.new()
	glow.position = Vector3(-5.5,1.65,-3)
	glow.light_color = Color("#38BDF8")
	glow.light_energy = 2
	glow.omni_range = 7
	add_child(glow)
	mirror = Node3D.new()
	mirror.name = "GlassMirrorPivot"
	mirror.position = Vector3(-1,2,-3)
	add_child(mirror)
	var glass := _box("GlassMirror", Vector3.ZERO, Vector3(0.14,2.4,1.7), Color(0.32,0.78,0.95,0.72), mirror, true)
	glass.material_override = _material(Color(0.32,0.78,0.95,0.72), Color("#38BDF8"), 1.3, true)
	for i in range(3):
		var g := Node3D.new()
		g.name = "StoneGear%d" % (i+1)
		g.position = Vector3(2.5+i*2.0,1.6,-3.2)
		add_child(g)
		for tooth in range(10):
			var a := TAU*float(tooth)/10.0
			var t := _box("GearTooth", Vector3(cos(a)*0.72,sin(a)*0.72,0), Vector3(0.34,0.28,0.28), Color("#a87936"), g, true)
			t.rotation.z = a
		_cylinder("GearHub", Vector3.ZERO, 0.48,0.34, Color("#d08b32"), g)
		gears.append(g)
	_box("GearWall", Vector3(4.5,1.7,-3.8), Vector3(7.5,3.4,0.45), Color("#303943"))

func rotate_mirror() -> void:
	mirror_step = (mirror_step+1)%8
	mirror.rotation.y = float(mirror_step)*PI/4
	if mirror_step == 2:
		gear_lit[0] = true
		set_status("نیلی شعاع منعکس ہوئی — پہلا گیئر روشن ہوگیا!")
	else:
		set_status("آئینہ گھوم گیا۔ درست زاویہ تلاش کریں۔")

func fire_cyan() -> void:
	if mirror_step == 2:
		gear_lit[1] = true
		set_status("سیان توانائی سے دوسرا گیئر چارج ہوگیا!")
	else:
		set_status("پہلے آئینے کو درست زاویے پر لائیں۔")

func fire_amber() -> void:
	if gear_lit[0] and gear_lit[1]:
		gear_lit[2] = true
		set_status("عنبر توانائی! تیسرا گیئر فعال ہوگیا۔")
	else:
		set_status("عنبر توانائی سے پہلے دو گیئر روشن کریں۔")

func try_open_vault() -> void:
	if gear_lit.all(func(v: bool) -> bool: return v):
		vault_open = true
		set_status("Chrono-Vault کھل رہا ہے — ڈیمو مکمل!")
	else:
		var count := 0
		for v in gear_lit:
			if v: count += 1
		set_status("Vault بند ہے — %d/3 گیئر فعال ہیں۔" % count)

func set_status(message: String) -> void:
	status_text = message
	var ui := get_node_or_null("MobileUI")
	if ui and ui.has_method("show_status"):
		ui.show_status(message)

func _material(color: Color, emission: Color = Color(0,0,0), power: float = 0, transparent: bool = false) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = 0.72
	if transparent:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	if power > 0:
		m.emission_enabled = true
		m.emission = emission
		m.emission_energy_multiplier = power
	return m

func _box(n: String, pos: Vector3, size: Vector3, color: Color, parent: Node = null, no_collision: bool = false) -> MeshInstance3D:
	var target: Node = self if parent == null else parent
	var m := MeshInstance3D.new()
	m.name = n
	var mesh := BoxMesh.new()
	mesh.size = size
	m.mesh = mesh
	m.material_override = _material(color)
	m.position = pos
	target.add_child(m)
	if not no_collision:
		var body := StaticBody3D.new()
		body.name = n+"_Body"
		m.add_child(body)
		var cs := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		cs.shape = shape
		body.add_child(cs)
	return m

func _sphere(n: String, pos: Vector3, radius: float, color: Color) -> MeshInstance3D:
	var m := MeshInstance3D.new()
	m.name = n
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius*2
	m.mesh = mesh
	m.material_override = _material(color)
	m.position = pos
	add_child(m)
	return m

func _cylinder(n: String, pos: Vector3, radius: float, height: float, color: Color, parent: Node = null) -> MeshInstance3D:
	var target: Node = self if parent == null else parent
	var m := MeshInstance3D.new()
	m.name = n
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	m.mesh = mesh
	m.material_override = _material(color)
	m.position = pos
	target.add_child(m)
	return m
