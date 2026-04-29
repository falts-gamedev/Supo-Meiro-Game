extends RigidBody3D

@onready var rc = $RayCast3D
var damage = 20
var was_looked: bool = false

var speed = 100
@export var side_right: bool = true

func _physics_process(delta: float) -> void:
	if side_right:
		if was_looked: linear_velocity.x = speed * delta 
		$"boomba 2_0".rotation_degrees.y = 0
	else:
		if was_looked: linear_velocity.x = -speed * delta
		$"boomba 2_0".rotation_degrees.y = 180
	
	if rc.is_colliding():
		if side_right:
			side_right = false
			rc.target_position.x = -1
		else:
			side_right = true
			rc.target_position.x = 1

func _on_area_3d_body_entered(body: Node3D) -> void:
	var can = body.position.y > $Area3D/CollisionShape3D.position.y
	if body.name == "player" and can:
		if body.velocity.y < 0:
			body.force_jump("low")
			queue_free()

func _on_hurtbox_body_entered(body: Node3D) -> void:
	var can = body.position.y < $Area3D/CollisionShape3D.position.y
	if body.name == "player" and can:
		body.damage(signi(body.global_position.x-global_position.x))


func _on_visible_on_screen_notifier_3d_screen_entered() -> void:
	was_looked = true
