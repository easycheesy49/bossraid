class_name HealthComponent
extends Node

@export var body : CharacterBody2D
@export var sprite : AnimatedSprite2D
@export var self_modulate : Color
@export var healthbar : TextureProgressBar
@export var damage_reduction : float = 1.0

@export var max_health : float
@export var current_health : float

@export var iFrameTimer : Timer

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
			check_health()
			if iFrameTimer:
				iFrameTimer.start()
	pass

func die() -> void:
	body.queue_free()
	pass

func check_health() -> void:
	if current_health <= 0:
		current_health = 0
		die()
	if healthbar:
		healthbar.value = current_health / max_health * healthbar.max_value
