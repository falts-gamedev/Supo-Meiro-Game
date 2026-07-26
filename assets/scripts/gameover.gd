extends Control

func _ready() -> void:
	Global.player_lifes = 3
	GameConfig.data["current_level"] = "level1"
	SaveLoadDataManager.save_game_data(GameConfig.data)

func _on_timer_timeout() -> void:
	TransitionScene.change_scene("res://assets/scenes/title.tscn", "in_out",1,2,1, false, false)
