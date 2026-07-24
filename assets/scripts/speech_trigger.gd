extends Area3D

@export var text: String = "triggered"

func _ready() -> void:
	self.connect("body_entered", trigerred)

func trigerred():
	%subtitle_manager.speech(text)


func _on_speech_trigger_body_entered(body: Node3D) -> void:
	%subtitle_manager.speech("SPEECH_1")
