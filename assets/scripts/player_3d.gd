extends CharacterBody3D
@onready var camera = $head/camera
@onready var head = $head as Node3D
@onready var crosshair = $head/camera/crosshair as RayCast3D
@onready var f_sound_detecter = $footsteps_sound_detecter as RayCast3D

const SPEED = 3.0 #3.0
const RUN_SPEED = 8.0
const JUMP_VELOCITY = 4.5
var sensi = 0.007
var max_look_angle = 89
var speed: float = SPEED
var stamina_less_speed = 11
var is_walking: bool = false

var flashlight_state = false
var crosshair_collider: Node3D = null

@export_category("headBob")
@export var headbob_frequency := 4
@export var headbob_amplitude := 0.01
var headbob_time :=0.0
var can_footsteps_sound: bool = false

var input_dir
var pression_down = true
var jumpscare_chance: float = 0

var pression_down_value: float = 0

var cam_default_origin 

func _ready() -> void:
	%"3d_hud".modulate.a = 0
	cam_default_origin = camera.transform.origin
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	%"3d_hud".flash_screen()
	$AnimationPlayer.play("wake_uping")
	Global.player_static = true
	await $AnimationPlayer.animation_finished
	Global.player_static = false
	%"3d_hud".fade_show()
	
func _physics_process(delta: float) -> void:
	# Add the gravity.

	#if f_sound_detecter.is_colliding() and is_walking:
	#	var collider = f_sound_detecter.get_collider()
	#	if collider.is_in_group("Sound_Grass") and not $footsteps_sound.playing:
	#		if not Input.is_action_pressed("Run"):
	#			$footsteps_sound.play()


	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if flashlight_state:
		$head/camera/lanterna.show()
		Global.pression += randi_range(3,7) * delta
	else:
		$head/camera/lanterna.hide()
	
	if Input.is_action_pressed("Run") and input_dir and Global.stamina3d > 10:
		speed = RUN_SPEED
		Global.stamina3d -= stamina_less_speed * delta
		Global.pression += randi_range(5,10) * delta
	else:
		speed = SPEED
	
	if not Input.is_action_pressed("Run") and not flashlight_state:
		if Global.pression < 87 and Global.pression > 75:
			Global.pression -= pression_down_value * delta
		elif Global.pression <= 70 and Global.pression > 0:
			Global.pression -= pression_down_value/2 * delta
		else:
			Global.pression -= randf_range(3,15) * delta
	
	if Global.player_in_selfzone or Global.papers_collected == 5:
		Global.pression = 0
	
	
	if Input.is_action_just_pressed("Collect") and crosshair_collider != null:
		collect_item()
	if Input.is_action_just_pressed("TurnFlashlight"):
		if Global.has_flashlight and !flashlight_state:
			flashlight_state = true
		elif Global.has_flashlight and flashlight_state:
			flashlight_state = false

	input_dir = Input.get_vector("MoveLeft", "MoveRight", "MoveUp", "MoveDown")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction and !Global.player_static:
		is_walking = true
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		is_walking = false
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
		camera.position = lerp(camera.position, Vector3.ZERO, 8 * delta)
		headbob_time = 0

		
	if not input_dir:
		Global.stamina3d += stamina_less_speed/2 * delta

	move_and_slide()
	
	headbob_time += delta * velocity.length() * float(is_on_floor())
	if not Global.player_jumpscared:
		if is_walking: 
			camera.transform.origin = headbob(headbob_time)
		
	
	if crosshair.is_colliding():
		crosshair_collider = crosshair.get_collider()
		Global.current_cross_state = "action"
	else:
		crosshair_collider = null
		Global.current_cross_state = "default"
	
	
	pression_manager(delta)
func headbob(headbob_time):
	var headbob_position = Vector3.ZERO
	headbob_position.y = sin((headbob_time * headbob_frequency) * headbob_amplitude)/8
	headbob_position.x = cos((headbob_time * headbob_frequency/2) * headbob_amplitude)/8
	if headbob_position.y > -0.05 and headbob_position.y < 0.05:
		can_footsteps_sound = true
	else:
		if can_footsteps_sound:
			_on_footsteps()
			print("footsteppou")
			can_footsteps_sound = false
	print(headbob_position.y)
	return headbob_position

func _input(event):
	if not Global.player_static:
		if event is InputEventMouseMotion:
			rotate_y(-event.relative.x * sensi)
			head.rotate_x(-event.relative.y * sensi)
			head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(90))

func collect_item():
	if crosshair_collider.is_in_group("PaperItem"):
		crosshair_collider.queue_free()
		Global.papers_collected +=1
		if Global.papers_collected == 5:
			%subtitle_manager.speech("SPEECH_4", 4, true)
	elif crosshair_collider.is_in_group("Flashlight"):
		crosshair_collider.queue_free()
		Global.has_flashlight = true
	elif crosshair_collider.is_in_group("ReadPaper"):
		crosshair_collider.queue_free()
		%read_paper.enter()

func pression_manager(delta):
	if Global.pression >= 60.0:
		var video_alpha =remap(Global.pression, 75.0, 100.0, 0.0, 0.6)
		%sfx.modulate = Color(1,1,1,video_alpha)
		
		
	if Global.pression >= 99 and Global.player_jumpscared == false:
		jumpscare()
	
func jumpscare():
	#var tween_head = get_tree().create_tween()
	Global.player_jumpscared = true
	if not flashlight_state:
		while flashlight_state == false:
			await get_tree().process_frame
	Global.player_static = true
	head.rotation.x = 0
	#tween_head.tween_property(head, "rotation_degrees", Vector3(0, head.rotation_degrees.y, head.rotation_degrees.z), 0.3)
	
	#tween_head.tween_property(camera, "rotation:x", 0, 0.2)
	$AnimationPlayer.play("jumpscare")
	await $AnimationPlayer.animation_finished
	TransitionScene.change_scene("res://assets/scenes/map_3d.tscn", "in_out", 1,4,1, false, false)

func _on_jumpscare_check_frequence_timeout() -> void:
	pression_down_value = randi_range(-20,15)

	if Global.pression >= 85:
		jumpscare_chance = randf_range(remap(Global.pression, 90.0, 100.0, 0.0, 100.0), 200.0)
	if Global.pression >= 85 and jumpscare_chance >= 195.0 and Global.player_jumpscared == false:
		jumpscare()

func anim_speech(text: String, duration: float):
	%subtitle_manager.speech(text, duration, true)

func final_cutscene():
	Global.player_static = true
	var pos_tween =  get_tree().create_tween()
	var rot_tween = get_tree().create_tween()
	var rot_tween2 = get_tree().create_tween()
	$head/monster.show()
	pos_tween.tween_property(self, "position", Vector3(31.526,2.326,-79.58), 0.2)
	rot_tween.tween_property(head, "rotation_degrees", Vector3.ZERO, 0.2)
	rot_tween2.tween_property(self, "rotation", Vector3.ZERO, 0.2)
	await get_tree().create_timer(0.2).timeout
	$AnimationPlayer.play("final_animation")
	await $AnimationPlayer.animation_finished
	TransitionScene.change_scene("res://assets/credits/credits.tscn","in_out", 1, 1, 1, false, true)

func anim_blink():
	%"3d_hud".die()


func _on_footsteps() -> void:
	if is_walking:
		var foot_sound = $footsteps_sound.duplicate()
		add_child(foot_sound)
		foot_sound.auto_delete = true
		foot_sound.play()
