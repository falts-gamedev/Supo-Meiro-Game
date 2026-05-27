extends Control

@onready var life_bar = $life/lifebar
@onready var meiroHead = $life/meiro_head as TextureRect
@onready var stamina_bar = $stamina/stamina_bar as ProgressBar
var old_life = Global.life


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$fade_hud.play("fade_out")
	$life/lifes.text = "x"+str(Global.player_lifes)
	Global.connect("player_damaged", damaged)
	
	while not Global.finished_intro:
		await get_tree().process_frame
	$fade_hud.play("fade_in")

func _process(delta: float) -> void:
	$Label.text = str(Engine.get_frames_per_second())
	
	if old_life != Global.life:
		old_life = Global.life
		animate_life_bar()
	stamina_bar.value = Global.stamina


func animate_life_bar():
	var tween = get_tree().create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(life_bar, "value", Global.life, 0.2)
	if Global.life == 0:
		$life/meiro_head.modulate = Color(1,0.5,0.5,1)

func damaged():
	$life/damage_anim.play("damage")
	
	var mh_dup = meiroHead.duplicate() as TextureRect
	add_child(mh_dup)
	var tween = get_tree().create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(mh_dup, "position", Vector2(mh_dup.position.x,mh_dup.position.y+40), 0.5)
	var tween_alpha = get_tree().create_tween()
	tween_alpha.tween_property(mh_dup, "modulate", Color(1,1,1,0), 0.4)
	
	await tween_alpha.finished
	mh_dup.queue_free()
