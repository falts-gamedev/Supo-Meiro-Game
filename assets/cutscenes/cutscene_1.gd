extends Control

@onready var alert = $alert as Label
@onready var video = $VideoStreamPlayer as VideoStreamPlayer
@onready var skip_loading = $loading as AnimatedSprite2D



func _ready() -> void:
	$AnimationPlayer.play("intro")
	await $AnimationPlayer.animation_finished
	video.play()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Skip"):
		skip_loading.play("loading")
	if Input.is_action_just_released("Skip"):
		skip_loading.stop()

func _on_loading_animation_finished() -> void:
	transition()

func transition():
	video.paused = true
	$transition/anim.play("exit")
	await $transition/anim.animation_finished
	get_tree().change_scene_to_file("res://assets/scenes/level1.tscn")
