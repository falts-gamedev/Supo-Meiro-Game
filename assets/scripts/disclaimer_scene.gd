extends Control

func _ready() -> void:
	TransitionScene.enter_scene(1)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Skip"):
		TransitionScene.change_scene("res://assets/scenes/configs/select_language.tscn", "in_out", 1,1,1, false)
		
