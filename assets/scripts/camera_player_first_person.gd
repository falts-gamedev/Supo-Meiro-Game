extends Camera3D
@export var target: Node3D
@export var smooth: float = 5
@export var min_x: float = 0
@export var max_x: float = 408
var in_head = false
var can_head = false
var sens = 0.2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not target.dead and not in_head:
		position.x = clamp(lerpf(position.x, target.position.x, smooth * delta), min_x, max_x)
	if can_head:
		global_position = %player.get_node("cam_pos").global_position
		rotation =  -%player.get_node("body").rotation

func header():
	if in_head:
		return
	in_head = true
	var tween_pos = get_tree().create_tween()
	tween_pos.set_ease(Tween.EASE_IN_OUT)
	var tween_rot = get_tree().create_tween()
	tween_pos.tween_property(self, "global_position", %player.get_node("cam_pos").global_position, 4)
	tween_rot.tween_property(self, "rotation_degrees", Vector3(0, -90,0), 6)
	await tween_rot.finished
	can_head = true
	%player.third_person()
	$"../../AnimationPlayer".play("intro")
	return
