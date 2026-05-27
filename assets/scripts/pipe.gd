extends StaticBody3D

@export var scene_path = ""
@export var enterble: bool = true

func _ready() -> void:
	if not enterble:
		$enter_detect.queue_free()
		$CollisionShape3D.set_deferred("disabled", true)
		while not Global.finished_intro:
			await get_tree().process_frame
		$CollisionShape3D.set_deferred("disabled", false)

func player_entered():
	TransitionScene.change_scene(scene_path, "in_out", 1,1,1, true)
	
