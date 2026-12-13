extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.play_audio.connect(play_stream)
	pass # Replace with function body.


func play_stream(audioStream : String) -> void:
	print(audioStream)
	stream = load(audioStream)
	play()
	pass
