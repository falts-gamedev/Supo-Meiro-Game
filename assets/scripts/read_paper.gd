extends Control

var entered: bool = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Skip") and entered:
		exit()
		entered = 0

func enter():
	$AnimationPlayer.play("enter")
	Global.player_static = true
	entered = true

func exit():
	$AnimationPlayer.play("exit")
	Global.player_static = false
