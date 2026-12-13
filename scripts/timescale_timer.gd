extends Timer

@onready var progress_bar := $TextureProgressBar
@onready var label := $TextureProgressBar/Label
@onready var cooldownTimer := $TextureProgressBar/Label/Timer

var label_number : int = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not is_stopped(): progress_bar.value = (wait_time - time_left) / wait_time * 100
	if progress_bar.value == 100 and cooldownTimer.is_stopped():
		print("up")
		label_number += 1
		label.text = str(label_number)
		cooldownTimer.start()
	pass
