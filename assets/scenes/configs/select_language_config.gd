extends Control

@onready var ptbr = $VBoxContainer/HBoxContainer/ptbr as Button
@onready var eng = $VBoxContainer/HBoxContainer/eng as Button
@onready var span = $VBoxContainer/HBoxContainer/span as Button

var selected_language: String = "en-US"

func  _ready() -> void:
	if GameConfig.data["language"] == "es-ES":
		span.button_pressed = true
		_on_span_pressed()
	elif GameConfig.data["language"] == "pt-BR":
		ptbr.button_pressed = true
		_on_ptbr_pressed()

func _process(delta: float) -> void:
	TranslationServer.set_locale(selected_language)
	
	if Input.is_action_just_pressed("Skip"):
		exit_and_save()
	#if eng.button_pressed == false and eng.button_pressed == false and eng.button_pressed == false:
	#	eng.button_pressed = true

func _on_ptbr_pressed() -> void:
	selected_language = "pt-BR"

func _on_eng_pressed() -> void:
	selected_language = "en-US"

func _on_span_pressed() -> void:
	selected_language = "es-ES"

func exit_and_save():
	GameConfig.data["language"] = selected_language
	await SaveLoadDataManager.save_game_data(GameConfig.data)
	TransitionScene.change_scene("res://assets/scenes/headset_warn.tscn", "in_out", 1,2,1, false, false)

func _on_button_hover() -> void:
	$button_hover.play()
