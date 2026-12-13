extends Button

func _ready() -> void:
	SignalBus.play_audio.emit("res://assets/sfx/freesound_community-success-fanfare-trumpets-6185.mp3")

func _pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/THE_ONE_ROOM.tscn")
