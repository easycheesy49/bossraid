extends "res://scripts/enemy_placeholder.gd"

@onready var sprite2 : AnimatedSprite2D = $Sprite2D
@onready var warning : Sprite2D = $warning
@onready var HC := $healthComponent

var attackPoints : Array[Sprite2D]



func _on_timer_timeout() -> void:
	avalanche()
	pass # Replace with function body.

func avalanche() -> void:
	
	for i in range(8):
		var rand_x = randf_range(-900, 900)
		var rand_y = randf_range(-700, 400)
		var newWarning = warning.duplicate()
		attackPoints.append(newWarning)
		get_tree().root.add_child(newWarning)
		newWarning.global_position = Vector2(rand_x, rand_y)
		newWarning.visible = true
		#print(i)
		SignalBus.start_avalanche.emit()
	
	await get_tree().create_timer(1.0).timeout
	
	for i in attackPoints:
		if i.get_child(0).find_child("Area2D"):
			var area = i.get_child(0).find_child("Area2D") as Area2D
			var hit_bodies = area.get_overlapping_bodies()
			for j in hit_bodies:
				if j.is_in_group("player") and j.find_child("healthComponent"):
					HC.deal_damage(j.find_child("healthComponent"), 10)

	await get_tree().create_timer(1.0).timeout
	
	for i in attackPoints:
		i.queue_free()
	attackPoints.clear()
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and body.find_child("healthComponent"):
		HC.deal_damage(body.find_child("healthComponent"), 10)
	pass # Replace with function body.


func _on_player_detection_area_body_entered(body: Node2D) -> void:
	if sprite2.self_modulate != Color.WHITE: return
	if body.is_in_group("player"):
		var tween = create_tween()
		tween.tween_property(sprite2, "self_modulate", Color.TRANSPARENT, 6.0)
		await tween.finished
		var rand_x = randf_range(-900, 900)
		var rand_y = randf_range(-700, 400)
		global_position = Vector2(rand_x, rand_y)
		sprite2.self_modulate = Color.WHITE
		
	pass # Replace with function body.
