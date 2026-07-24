extends Node3D

@onready var world:= %WorldEnvironment as WorldEnvironment

var env: Environment
@export var target_density := 1
@export var transition_time := 1


func _ready() -> void:
	Global.life = 100
	env = get_viewport().world_3d.environment
	
	GameConfig.data["current_level"] = "level2"
	SaveLoadDataManager.save_game_data(GameConfig.data)
	
func activate_fog(dens = 1):
	world.environment.fog_enabled = true
	var tween = create_tween()
	var tween2= create_tween()
	tween.tween_property(env, "fog_density", dens, transition_time)
	tween2.tween_property(env, "fog_sky_affect", 1, 1)

func _on_fog_activate_area_body_entered(body: Node3D) -> void:
	activate_fog()

func _on_fog_off_area_2_body_entered(body: Node3D) -> void:
	var tween = create_tween()
	var tween2= create_tween()
	tween.tween_property(env, "fog_density", 0.0, transition_time)
	tween2.tween_property(env, "fog_sky_affect", 0, 5)
	await tween2.finished
	world.environment.fog_enabled = false


func _on_cam_in_trigger_area_entered(area: Area3D) -> void:
	%Camera.header()


func _on_fog_activate_area_2_body_entered(body: Node3D) -> void:
	activate_fog(0.85)
