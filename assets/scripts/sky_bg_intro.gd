extends Node3D

func _ready() -> void:
	await get_tree().create_timer(2).timeout
	var tween_rot = get_tree().create_tween()
	tween_rot.tween_property(self, "rotation_degrees", Vector3(-130,0,0), 2)
	await tween_rot.finished
	queue_free()
