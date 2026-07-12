extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label.text = "Pression: " + str(Global.pression)
	$Label2.text = "jumpscared: " + str(Global.player_jumpscared)
	
	$papers.text = tr("T_PAPERS") + str(Global.papers_collected) + "/5"
	$Label3.text = "FPS: " + str(Engine.get_frames_per_second())
	$Label4.text = "player head rotation" + str($"../../player3d".head.rotation_degrees)
	$Label5.text = "chanced de jjumps " + str($"../../player3d".jumpscare_chance)
	if Global.papers_collected >= 1:
		$paper.show()
	if Global.papers_collected >= 2:
		$paper2.show()
	if Global.papers_collected >= 3:
		$paper3.show()
	if Global.papers_collected >= 4:
		$paper4.show()
	if Global.papers_collected >= 5:
		$paper5.show()
	
	$stamina/ProgressBar.value = Global.stamina3d
	
	$cross.play(Global.current_cross_state)

func flash_screen():
	$ColorRect/AnimationPlayer.play("waking")

func die():
	$ColorRect/AnimationPlayer.play("dying")
	await $ColorRect/AnimationPlayer.animation_finished
	#TransitionScene.change_scene()
	
func fade_hide():
	var tween = get_tree().create_tween()
	tween.tween_property(self, "modulate:a", 0, 1)
	
func fade_show():
	var tween  = get_tree().create_tween()
	tween.tween_property(self, "modulate:a", 1, 1)
