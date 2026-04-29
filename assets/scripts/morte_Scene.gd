extends Control

func _ready() -> void:
	$lifes.text = "x"+ str(Global.player_lifes+1) 
	await get_tree().create_timer(1).timeout
	lifes_anim()
	await get_tree().create_timer(4).timeout
	get_tree().change_scene_to_file("res://assets/scenes/level"+str(Global.player_current_level)+".tscn")
	TransitionScene.change_scene("res://assets/scenes/level"+str(Global.player_current_level)+".tscn", "out", 0,1,1)

func lifes_anim():
	$anim.play("damaged")
	$lifes.text = "x"+str(Global.player_lifes)
	var lifes_dup = $lifes.duplicate()
	lifes_dup.text = "-1"
	add_child(lifes_dup)
	var tween = get_tree().create_tween()
	var tween_alpha = get_tree().create_tween()
	tween.tween_property(lifes_dup, "position", Vector2(lifes_dup.position.x, lifes_dup.position.y+90), 1.5)
	tween_alpha.tween_property(lifes_dup, "modulate", Color(1,1,1,0), 1.4)
	await tween_alpha.finished
	lifes_dup.queue_free()
