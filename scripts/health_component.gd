class_name HealthComponent
extends Node

@export var game_over_rect : ColorRect
@export var cam : Camera2D

@export var body : CharacterBody2D
@export var sprite : AnimatedSprite2D
@export var self_modulate : Color
@export var healthbar : TextureProgressBar
@export var damage_reduction : float = 1.0

@export var max_health : float
@export var current_health : float

@export var iFrameTimer : Timer

@export var kill_count : int = 0

func _ready() -> void:
	SignalBus.up_kill_count.connect(check_kill_count)

func initialize_health() -> void:
	if not body: return
	current_health = max_health
	check_health()
	pass

func deal_damage(enemyHC : HealthComponent, damage : float) -> void:
	enemyHC.take_damage(damage)
	pass

func take_damage(damage : float) -> void:
	if not iFrameTimer or iFrameTimer.is_stopped():
		current_health = current_health - (damage * damage_reduction)
		
		if damage_reduction > 0.0:
			var tween = create_tween()
			sprite.self_modulate = Color.DARK_RED
			tween.tween_property(sprite, "self_modulate", self_modulate, 0.3)
			if iFrameTimer:
				iFrameTimer.start()
			check_health()
		else:
			SignalBus.play_audio.emit("res://assets/sfx/1247_metallic-clang-03.mp3")
			
	pass



func die() -> void:
	body.visible = false
	body.process_mode = Node.PROCESS_MODE_DISABLED
	body.add_to_group("dead")
	if body.is_in_group("player"):
		var tween = create_tween()
		tween.tween_property(game_over_rect, "self_modulate", Color.WHITE, 2.0)
		await tween.finished
		get_tree().change_scene_to_file("res://scenes/game_over_screen.tscn")
		
	else:
		SignalBus.up_kill_count.emit()



func check_health() -> void:
	if current_health <= 0:
		current_health = 0
		die()
	if healthbar:
		healthbar.value = current_health / max_health * healthbar.max_value

func check_kill_count() -> void:
	kill_count += 1
	if kill_count >= 4:
		if body.is_in_group("player"):
			var tween2 = create_tween()
			tween2.tween_property(cam, "global_position", Vector2(0, -435), 1.0)
			SignalBus.end_of_game.emit()
