extends Node3D


func _on_speech_trigger_body_entered(body: Node3D) -> void:
	%subtitle_manager.speech("SPEECH_1", 3, true)


func _on_speech_trigger_2_body_entered(body: Node3D) -> void:
	%subtitle_manager.speech("SPEECH_2", 2, true)
