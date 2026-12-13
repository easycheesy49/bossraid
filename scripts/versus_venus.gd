extends "res://scripts/enemy_placeholder.gd"

@onready var HC : HealthComponent = $healthComponent

const SPEED = 100.0

var lasering = false

var line_origin : Vector2
var line_target : Vector2
var color : Color
var width : float

var direction : Vector2 = Vector2.ZERO
var player : CharacterBody2D

func _enter_tree() -> void:
	if get_tree().get_first_node_in_group("player"):
		player = get_tree().get_first_node_in_group("player") as CharacterBody2D

func _physics_process(delta: float) -> void:
	if player:
		direction = global_position.direction_to(player.global_position)
	if direction:
		velocity = direction.normalized() * SPEED
		move_and_slide()

func lazer_shot() -> void:
	if player:
		lasering = true
		var player_position = player.global_position
		print(global_position)
		line_origin = global_transform.origin.normalized()
		line_target = player_position.normalized() * 3000
		color = Color.YELLOW
		width = 1.0
		queue_redraw()
		await get_tree().create_timer(1.0).timeout
		color = Color.RED
		width = 10.0
		queue_redraw()
		await get_tree().create_timer(1.0).timeout
		color = Color.TRANSPARENT
		queue_redraw()
	pass

func _draw() -> void:
	if lasering == false: return
	for i in range(-150, 300, 150):
		draw_line(line_origin, line_target + Vector2(i, i) * 10, color, width)
		if color == Color.RED:
			raycast(line_target, i)
				
			

func raycast(line_target : Vector2, i: int) -> void:
	var raycast = RayCast2D.new()
	add_child(raycast)
	raycast.target_position = line_target + Vector2(i, i) * 10
	
	raycast.force_raycast_update()
	var collider = raycast.get_collider()
	print(collider)
	if collider:
		if collider.is_class("CharacterBody2D"):
			collider = collider as CharacterBody2D
			if collider.is_in_group("player"):
				if collider.find_child("healthComponent"):
					var enemyHC : HealthComponent = collider.find_child("healthComponent")
					HC.dea
	await get_tree().create_timer(1.0).timeout
	raycast.queue_free()

func _on_laser_timer_timeout() -> void:
	lazer_shot()
	pass # Replace with function body.
