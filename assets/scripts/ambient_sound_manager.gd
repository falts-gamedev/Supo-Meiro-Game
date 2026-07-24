extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$crickets.play()
	while Global.no_ambient_sound == false:
		await get_tree().create_timer(randi_range(3,15)).timeout
		$owl.pitch_scale = randf_range(0.8,1.2)
		$owl.play()
		await $owl.finished
	

func _process(delta: float) -> void:
	if Global.no_ambient_sound:
		$crickets.stop()
		$owl.stop()
