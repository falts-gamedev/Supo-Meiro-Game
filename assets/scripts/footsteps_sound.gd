extends AudioStreamPlayer3D

var auto_delete: bool = false

func _ready() -> void:
	pitch_scale = randf_range(0.80,1.20)

func _on_finished() -> void:
	if auto_delete:
		queue_free()
		
