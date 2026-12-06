extends TextureProgressBar

@onready var textLabel : Label = $healthbarLabel

func _on_value_changed(new_value: float) -> void:
	textLabel.text = str(roundi(new_value), "%")
	pass # Replace with function body.
