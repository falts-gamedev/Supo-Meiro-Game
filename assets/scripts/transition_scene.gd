extends Control

@onready var colorrect = $CanvasLayer/ColorRect as ColorRect
@onready var loading_text = $CanvasLayer/loading_text as Label

func change_scene(scene_path: String, ease: String = "none", duration_in:float= 0, duration: float = 1,duration_out: float=0, loading_indicator: bool = true):
	var tween_in = get_tree().create_tween()
	var text_tween = get_tree().create_tween()
	mouse_filter = Control.MOUSE_FILTER_STOP
	if loading_indicator:
		text_tween.tween_property(loading_text, "modulate", Color(1,1,1,1), duration_in)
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
	var tween_out = get_tree().create_tween()
	var text_tween_out = get_tree().create_tween()

	if loading_indicator:
		text_tween_out.tween_property(loading_text, "modulate", Color(1,1,1,0), duration_out)
	if ease == "out" or ease == "in_out":
		tween_out.tween_property(colorrect, "color", Color(0,0,0,0), duration_out)
		await tween_out.finished
	colorrect.color = Color(0,0,0,0)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
