extends Control

@onready var alert = $alert as Label
@onready var video = $VideoStreamPlayer as VideoStreamPlayer
@onready var skip_loading = $RadialProgress as RadialProgress

var needed_time = 3.0
var time_count = 0

var loading_fade_time = 0.5

func _ready() -> void:
	$AnimationPlayer.play("intro")
	await $AnimationPlayer.animation_finished
	video.play()
	$subtitle_manager.played_video($subtitle_manager.cutscene1, video)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Skip"):
		var tween_fade = get_tree().create_tween()
		tween_fade.tween_property(skip_loading, "modulate", Color(1,1,1,1), loading_fade_time)
	if Input.is_action_pressed("Skip"):
		time_count += delta
	if Input.is_action_just_released("Skip"):
		time_count = 0
		var tween_fade = get_tree().create_tween()
		tween_fade.tween_property(skip_loading, "modulate", Color(1,1,1,0), loading_fade_time)

	skip_loading.progress = lerp(skip_loading.progress, (time_count/needed_time)*100, 0.2)
	
	if time_count >= needed_time:
		transition()

func transition():
	video.paused = true
	TransitionScene.change_scene("res://assets/scenes/level1.tscn", "in_out", 1,3,1, true)


func _on_video_stream_player_finished() -> void:
	transition()
