extends Area3D

@export var text: String = "triggered"

func _ready() -> void:
	self.connect("body_entered", trigerred)

func trigerred():
	%subtitle_manager.speech("")
