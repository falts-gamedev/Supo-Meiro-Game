extends Control
var can_interact


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Exit") and can_interact:
		get_tree().quit(0)
	if Input.is_action_just_pressed("Restart") and can_interact:
		can_interact = false
		TransitionScene.change_scene("res://assets/scenes/map_3d.tscn","in_out",1,4,1,true,false)
		
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	can_interact = true
