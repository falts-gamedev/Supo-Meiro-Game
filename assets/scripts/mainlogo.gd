extends Control


func _ready() -> void:
	TransitionScene.enter_scene(1)

func _on_timer_timeout() -> void:
	TransitionScene.change_scene("res://assets/scenes/disclaimer.tscn","in_out",1,2,1,false,true)



# parabens achou um easter egg! Veja tambem: irmao urso
