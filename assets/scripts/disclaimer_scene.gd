extends Control

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Skip"):
		TransitionScene.change_scene("res://assets/cutscenes/cutscene_1.tscn", "in_out", 1,1,1, false)
