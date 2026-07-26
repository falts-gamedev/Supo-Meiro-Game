extends Control


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_newgame_pressed() -> void:
	GameConfig.data["current_level"] = "level1"
	await SaveLoadDataManager.save_game_data(GameConfig.data)
	loadgame()

func loadgame():
	if GameConfig.data["current_level"] == "level1":
		TransitionScene.change_scene("res://assets/cutscenes/cutscene_1.tscn", "in_out", 1,2,1, false)
	elif GameConfig.data["current_level"] == "level2":
		TransitionScene.change_scene("res://assets/scenes/level2.tscn", "in_out", 1,2,1, false)
	else:
		TransitionScene.change_scene("res://assets/scenes/map_3d.tscn", "in_out", 1,2,1, false, false)

func _on_loadgame_pressed() -> void:
	loadgame()


func _on_credits_pressed() -> void:
	TransitionScene.change_scene("res://assets/credits/credits.tscn", "in_out", 1,2,1, false)
	


func _on_button_mouse_entered() -> void:
	$button_hover.play()


func _on_button_2_pressed() -> void:
	OS.shell_open("https://discord.com/users/1170119355867086888")


func _on_button_pressed() -> void:
	OS.shell_open("https://faltsgamedev.itch.io/supo-meiro-game")
