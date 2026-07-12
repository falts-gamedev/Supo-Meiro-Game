extends Node3D


func _on_exit_house_body_entered(_body: Node3D) -> void:
	%subtitle_manager.speech("SPEECH_5", 3, true)
	$exit_house.queue_free()


func _on_enter_house_after_body_entered(_body: Node3D) -> void:
	if Global.papers_collected == 5: 
		$"../player3d".final_cutscene()

func _physics_process(_delta: float) -> void:
	Global.player_in_selfzone = true if $selfzone.has_overlapping_bodies() else false
