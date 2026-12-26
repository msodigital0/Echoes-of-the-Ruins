extends CanvasLayer
var player: CharacterBody3D
var main: Node
var status_label: Label

func _ready() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)
	status_label = Label.new()
	status_label.position = Vector2(18,14)
	status_label.size = Vector2(1050,48)
	status_label.text = main.status_text
	status_label.add_theme_font_size_override("font_size",20)
	status_label.add_theme_color_override("font_color",Color.WHITE)
	root.add_child(status_label)
	_add(root,"▲",Vector2(72,500),Vector2(74,68),func(): player.set_move(Vector2(0,-1)))
	_add(root,"▼",Vector2(72,640),Vector2(74,68),func(): player.set_move(Vector2(0,1)))
	_add(root,"◀",Vector2(0,570),Vector2(68,68),func(): player.set_move(Vector2(-1,0)))
	_add(root,"▶",Vector2(150,570),Vector2(68,68),func(): player.set_move(Vector2(1,0)))
	_add(root,"STOP",Vector2(72,570),Vector2(74,68),func(): player.set_move(Vector2.ZERO))
	_add(root,"JUMP",Vector2(245,620),Vector2(100,68),func(): _jump())
	_add(root,"RUN",Vector2(245,535),Vector2(100,68),func(): player.running = not player.running)
	_add(root,"ROTATE",Vector2(880,620),Vector2(120,68),func(): main.rotate_mirror())
	_add(root,"CYAN",Vector2(880,535),Vector2(120,68),func(): main.fire_cyan())
	_add(root,"AMBER",Vector2(1015,535),Vector2(120,68),func(): main.fire_amber())
	_add(root,"VAULT",Vector2(1015,620),Vector2(120,68),func(): main.try_open_vault())

func _jump() -> void:
	player.jump_requested = true

func show_status(message: String) -> void:
	if is_instance_valid(status_label):
		status_label.text = message

func _add(parent: Control, label: String, pos: Vector2, size: Vector2, callback: Callable) -> void:
	var b := Button.new()
	b.text = label
	b.position = pos
	b.size = size
	b.add_theme_font_size_override("font_size",17)
	b.pressed.connect(callback)
	parent.add_child(b)
