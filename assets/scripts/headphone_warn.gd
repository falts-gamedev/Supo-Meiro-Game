extends Control
# yea i know that i wrote the script name wrong
func _ready() -> void:
	$RichTextLabel.text = "[wave]"+tr("T_HEADSETWARN")

func _on_timer_timeout() -> void:
	TransitionScene.change_scene("res://assets/scenes/title.tscn","in_out",1,2,1,false,false)
