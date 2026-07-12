extends Control


@onready var subtitle_text = $current_subtitle as Label

var cutscene1: Dictionary={
	"1": [1.3, 3.9, "S_A1"], # inicio, fim, texto
	"2": [22.1, 24.9, "S_A2"],
	"3": [27, 29.4, "S_A3"],
	"4": [59.8, 63.9, "S_A4"],
	"5": [77.4, 80.4, "S_A5"]
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func speech(text, duration, read_sound: bool = false):
	subtitle_text.show()
	subtitle_text.text = tr(text)
	$mario_speech_sound.play()
	await get_tree().create_timer(duration).timeout
	$mario_speech_sound.stop()
	if subtitle_text.text == tr(text):
		subtitle_text.text = ""
		subtitle_text.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if subtitle_text.text == "":
		subtitle_text.hide()
	else:
		subtitle_text.show()

func played_video(data, video: VideoStreamPlayer):
	for sub in data:
		while video.stream_position < data[sub][0]:
			if get_tree().paused: return
			await get_tree().process_frame
		$debug.text = str(video.stream_position, ", ", data[sub][2])
		subtitle_text.text = tr(data[sub][2])
		while video.stream_position < data[sub][1]:
			if get_tree().paused: return
			await get_tree().process_frame
		subtitle_text.text = ""
		$debug.text = str(video.stream_position, ", ", data[sub][2])
