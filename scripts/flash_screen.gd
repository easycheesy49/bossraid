class_name ScreenFlash
extends ColorRect


func flash(parentScene : Node) -> void:
	var instance = duplicate()
	parentScene.add_child(instance)
	instance.visible = true
	var tween = create_tween()
	tween.tween_property(instance, "self_modulate", Color.TRANSPARENT, 0.2)
	tween.play()
	await tween.finished
	print("flash done")
	instance.visible = false
	instance.queue_free()
