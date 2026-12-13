extends "res://scripts/enemy_placeholder.gd"

@onready var shot : AnimatedSprite2D = $candy_shot
@onready var shotArea : Area2D = $candy_shot/Area2D
@onready var HC : HealthComponent = $healthComponent

# ADD PROJECTILES!



var SPEED = 300

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#print(direction)
	
	if direction != Vector2.ZERO:
		#sprite.play()
		velocity = SPEED * direction.normalized()
		if velocity:
			move_and_slide()
			return

func _on_candyshot_timer_timeout() -> void:
	
	var newShot : AnimatedSprite2D = shot.duplicate()
	add_child(newShot)
	print(global_transform.origin)
	newShot.global_position = global_transform.origin
	print(shot.global_position)
	newShot.visible = true
	newShot.add_to_group("candy")
	
	var shotTween := create_tween()
	shotTween.tween_property(newShot, "global_position", get_player_position(), 1.9)
	#SignalBus.play_audio.emit("res://assets/sfx/1191_clearing-throat-02.wav")
	await shotTween.finished
	await get_tree().create_timer(.1).timeout
	newShot.queue_free()
	pass # Replace with function body.

func get_player_position() -> Vector2:
	if not get_tree().get_nodes_in_group("player").is_empty():
		var node = get_tree().get_nodes_in_group("player")[0]
		#print(node)
		var player = node as CharacterBody2D
		return player.global_transform.origin
	else:
		return Vector2.ZERO

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if body.find_child("healthComponent"):
			var bodyHC = body.find_child("healthComponent")
			HC.deal_damage(bodyHC, 2.0)
	pass # Replace with function body.

func _exit_tree() -> void:
	for i in get_tree().get_nodes_in_group("candy"):
		i.queue_free()
