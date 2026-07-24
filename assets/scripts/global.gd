extends Node

var player_current_level: int = 1
var player_lifes: int = 3
var stamina3d: float = 100:
	set(value):
		stamina3d = clampf(value, 0,100)
var stamina: int = 100:
	set(value):
		stamina = clampi(value, 0,100)
var life: int:
	set(value):
		life = clampi(value, 0,100)

var papers_collected: int = 4

signal player_damaged

var finished_intro: bool = false

var current_cross_state = "default"
var has_flashlight = false
var player_static: bool = false
var player_in_selfzone: bool = false
var no_ambient_sound: bool = false

var pression: float = 0.0:
	set(value):
		pression = clampf(value, 0,100)
var player_jumpscared: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().scene_changed.connect(scene_reloaded)
	
func scene_reloaded():
	player_jumpscared = false
	pression = 0.0
	has_flashlight = false 
	current_cross_state = "default"
	papers_collected = 0
	stamina = 100
	stamina3d = 100
	player_static = false
	player_in_selfzone = false
	no_ambient_sound = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("DecreaseResolution") and get_tree().root.scaling_3d_scale + 0.1 <= 1:
		get_tree().root.scaling_3d_scale += 0.1
	if Input.is_action_just_pressed("IncreaseResolution") and get_tree().root.scaling_3d_scale - 0.1 > 0:
		get_tree().root.scaling_3d_scale -= 0.1
	if Input.is_action_just_pressed("ToggleFullscreen"):
		if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_WINDOWED:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	if Input.is_action_just_pressed("Exit"):
		if get_tree().paused:
			get_tree().paused = false
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		else:
			get_tree().paused = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
