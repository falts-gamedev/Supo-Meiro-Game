extends CanvasLayer

@onready var colorrect = $nodes/ColorRect as ColorRect
@onready var loading_indicators = $loading_indicator as Control
var in_transition: bool = false

func _ready() -> void:
	visible = false

func enter_scene(duration_out: float = 1):
	visible = true
	in_transition = true
	var tween_out = get_tree().create_tween()
	colorrect.color = Color(0,0,0,1)
	
	tween_out.tween_property(colorrect, "color", Color(0,0,0,0), duration_out)
	
	await tween_out.finished
	in_transition = false
	visible = false
	colorrect.color = Color(0,0,0,0)

func change_scene(scene_path: String, ease: String = "none", duration_in:float= 0, duration: float = 1,duration_out: float=0, loading_indicator: bool = true, await_end_transition_to_unpause: bool = true):
	if in_transition:
		return
	in_transition = true
	visible = true
	get_tree().paused = true
	var tween_in = get_tree().create_tween()
	var li_tween = get_tree().create_tween()
	tween_in.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	li_tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	if loading_indicator:
		li_tween.tween_property(loading_indicators, "modulate", Color(1,1,1,1), duration_in)
		$loading_indicator/anim.play("anim")
	if ease == "in" or ease == "in_out":
		tween_in.tween_property(colorrect, "color", Color(0,0,0,1), duration_in)
		await tween_in.finished
	colorrect.color = Color(0,0,0,1)
	
	ResourceLoader.load_threaded_request(scene_path)
	while ResourceLoader.load_threaded_get_status(scene_path) != ResourceLoader.THREAD_LOAD_LOADED:
		await get_tree().process_frame
	var loaded_scene = ResourceLoader.load_threaded_get(scene_path)
	
	await get_tree().create_timer(duration).timeout
	get_tree().change_scene_to_packed(loaded_scene)
	await get_tree().scene_changed
	if not await_end_transition_to_unpause:
		get_tree().paused = false
	var tween_out = get_tree().create_tween()
	tween_out.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	var li_tween_out = get_tree().create_tween()
	li_tween_out.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	if await_end_transition_to_unpause:
		get_tree().paused = false

	if loading_indicator:
		li_tween_out.tween_property(loading_indicators, "modulate", Color(1,1,1,0), duration_out)
	if ease == "out" or ease == "in_out":
		tween_out.tween_property(colorrect, "color", Color(0,0,0,0), duration_out)
		await tween_out.finished
	colorrect.color = Color(0,0,0,0)
	$loading_indicator/anim.stop()
	in_transition = false
	visible =false
	
