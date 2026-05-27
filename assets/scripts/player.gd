extends CharacterBody3D

@onready var body = $body as Node3D
@onready var hurtbox = $detecter/CollisionShape3D as CollisionShape3D
@onready var detecter = $detecter as Area3D

var can_player_enter_pipe: bool = false
var dead: bool = false
var can_flip: bool = true
var can_jumping = true
var can_dead: bool = true
var is_walking: bool = false
var running: bool = false
var invincible: bool = false
var locked: bool = false
var can_friction: bool = true

var decrease_stamina_speed: = 0.1 # in seconds
var increase_stamina_speed: = 0.3
var speed = 20 #5
var speed_running = 8.0
var fatigue = 1
var jump_velocity = 18.0 #13
var friction: float = 8
var acceleration: float = 10.0
var jump_max_time: float = 0.3
var jump_timer: float = 0.0
var knockback_force: float = 40

func _ready() -> void:
	Global.finished_intro = false
	can_friction = false
	locked = true
	
	await get_tree().create_timer(1).timeout
	
	velocity = Vector3(5, 18,0)
	await get_tree().create_timer(0.2).timeout
	while not is_on_floor():
		velocity.x = 5
		await get_tree().process_frame
	can_friction = true
	locked = false
	Global.finished_intro = true

func _physics_process(delta: float) -> void:
	if position.y < -1 and can_dead:
		on_death()
	# Handla a gravidade kk bro nah
	if not is_on_floor():
		velocity += get_gravity() * 2 * delta
	
	if running and is_walking:
		decrease_stamina()
	if not running or not is_walking:
		increase_stamina()
	
	if Input.is_action_pressed("Run") and Global.stamina > 5: # add stamina:
		running = true
	else:
		running = false

	# GG pulo 
	if Input.is_action_just_pressed("Jump") and is_on_floor() and not locked:
		can_jumping = true
		jump_timer_count()      
	if Input.is_action_pressed("Jump") and can_jumping:
		velocity.y = jump_velocity
	if Input.is_action_just_released("Jump"):
		jump_timer = 0
		can_jumping = false
	if jump_timer >= jump_max_time:
		can_jumping = false
	
	# Movimento
	var x_input: float= 0
	if not locked:
		x_input = Input.get_action_strength("MoveRight") - Input.get_action_strength("MoveLeft")
	var velocity_weight: float = delta * (acceleration if x_input else (friction if can_friction else 1))
	velocity.x = lerp(velocity.x, x_input*((speed if not running else speed_running)/fatigue), velocity_weight)
	
	if Input.is_action_just_pressed("EnterPipe"):
		if can_player_enter_pipe:
			var area = $pipe_detecter.get_overlapping_areas()[0]
			pipe_enter(area)
	
	
	
	if x_input != 0:
		is_walking = true
	else:
		is_walking = false
	
	if x_input > 0 and can_flip:
		body.rotation_degrees.y = 75
	elif x_input < 0 and can_flip:
		body.rotation_degrees.y = -75
	
	if Global.life == 0:
		on_death()
	move_and_slide()

func _on_detectorr_body_entered(body: Node3D) -> void:
	if body.is_in_group("PowerUps"):
		body.queue_free()
		Global.life += 20
		
func on_death():
	if not can_dead:
		return
	invincible = true
	Global.life = 0
	Global.player_lifes -=1
	$explosion/meiro_explode.rotation = body.rotation
	body.hide()
	$explosion.show()
	$CollisionShape3D.set_deferred("disabled", true)
	detecter.turn_hurtbox(false)
	axis_lock_linear_x = true
	axis_lock_linear_y = true
	dead = true
	can_dead = false
	can_flip = false
	
	var tween = create_tween()
	tween.tween_property($explosion/meiro_explode, "rotation_degrees", Vector3.ZERO, 0.5)
	
	$AnimationPlayer.play("on_death")
	await get_tree().create_timer(6).timeout
	
	TransitionScene.change_scene("res://assets/scenes/morteScene.tscn", "none", 1,0,0, false)

func force_jump(force: String = "medium"):
	if force == "low":
		velocity.y = 7.5
	elif force == "medium": # variable = player escolhe a altura
		velocity.y = 15
	else:
		velocity.y = 30

func jump_timer_count():
	while jump_timer < jump_max_time and can_jumping:
		jump_timer += get_process_delta_time()
		await get_tree().process_frame
	
func explode():
	$explosionSound.play()
	for part in $explosion/meiro_explode.get_children():
		if part is MeshInstance3D:
			var rb = RigidBody3D.new()
			var t = part.global_transform
			
			add_child(rb)
			rb.global_transform = t
			
			var col = CollisionShape3D.new()
			#col.shape = part.mesh.create_convex_shape()
			#col.shape = BoxShape3D.new()
			col.position = Vector3.ZERO
			
			rb.linear_damp = 0.5
			rb.angular_damp = 0.5
			
			rb.add_child(col)
			
			
			rb.axis_lock_linear_z = true
			#rb.set_collision_layer_value(2, true)
			#rb.set_collision_layer_value(1, false)
			#rb.set_collision_mask_value(1, true)
			#rb.set_collision_mask_value(2, false)
			
			part.get_parent().remove_child(part)
			rb.add_child(part)
			
			var dir = Vector3(
				randf_range(-1,1),
				randf_range(0,1),
				0
			).normalized()
			
			rb.apply_impulse(dir * 16)


#func _on_detectorr_area_entered(area: Area3D) -> void:
#	if area.get_collision_layer_value(6): # é um hurt box
#		var side = sign(self.position.x-area.global_position.x)
#		#print(self.position.x,"   ",area.global_position.x)
#		if not dead: damage(side)
		
func damage(damage_direction: int=0):
	if dead or invincible: return
	Global.emit_signal("player_damaged")
	Global.life -= 20
	fatigate(2, 4)
	detecter.turn_hurtbox(false)
	if damage_direction != 0:
		velocity.x = knockback_force * damage_direction
	await flash(8, 0.1)
	if not dead: detecter.turn_hurtbox(true)
	
func flash(times, time):
	invincible = true
	for t in range(times):
		if dead: break
		body.visible = false
		await get_tree().create_timer(time).timeout
		if dead: break
		body.visible = true
		await get_tree().create_timer(time).timeout
	invincible = false
	return

#func fade_color(color: Color,  duration_in: float, duration_out: float, ease: String = "none"):
#	var tween = get_tree().create_tween()
#	if ease == "in_out" or ease == "in":
#		tween.tween_property(body, "modulate", color, duration_in)
#		await tween.finished
#	else:
#		body.modulate = color
#		await get_tree().create_timer(duration_in).timeout
#
#	if ease == "in_out" or ease == "out":
#		tween.tween_property(body, "modulate", Color(1,1,1,1), duration_out)
#	else:
#		body.modulate = Color(1,1,1,1)


func _on_head_detecter_body_entered(body: Node3D) -> void:
	if body.is_in_group("BreakableBlock") and !is_on_floor() and velocity.y > 0:
		if body.has_method("destroy"):
			body.destroy()
		else:
			body.queue_free()

func fatigate(duration, force = 4): # fadiga o jogador
	fatigue = force
	var tween = get_tree().create_tween()
	tween.tween_property(self, "fatigue", 1, duration)
	
func decrease_stamina():
	if not $timers/stamina_decreaser_time.is_stopped():
		return
	while running or is_walking:
		$timers/stamina_decreaser_time.start(decrease_stamina_speed)
		await $timers/stamina_decreaser_time.timeout
		if running and is_walking: Global.stamina -= 1	
func increase_stamina():
	if not $timers/stamina_increase_time.is_stopped():
		return
	while running or is_walking:
		$timers/stamina_increase_time.start(increase_stamina_speed)
		await $timers/stamina_increase_time.timeout
		if not running or not is_walking: Global.stamina += 1	

func pipe_enter(area):
	locked = true
	invincible = true
	global_position.x = area.global_position.x
	body.scale -= Vector3(0.15,0.15,0.15)
	var piperentertween = get_tree().create_tween()
	piperentertween.tween_property(body, "global_position", Vector3(body.global_position.x, body.global_position.y-10, body.global_position.z), 2)
	await piperentertween.finished
	area.get_parent().player_entered()

func _on_pipe_detecter_area_entered(area: Area3D) -> void:
	if area.is_in_group("PlayerCanEnter"):
		can_player_enter_pipe = true

func _on_pipe_detecter_area_exited(area: Area3D) -> void:
	can_player_enter_pipe = false

func third_person():
	$body/MeshInstance3D.transparency = 1
