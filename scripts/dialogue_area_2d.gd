extends Area2D

signal dialogue_start

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.start_dialogue.connect(check_dialogue)
	pass # Replace with function body.

func check_dialogue() -> void:
	if get_overlapping_bodies().is_empty(): return
	
	for i in get_overlapping_bodies():
		if i.is_in_group("player"):
			dialogue_start.emit()
	pass
