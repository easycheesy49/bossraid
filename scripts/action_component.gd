class_name ActionComponent
extends Node

@export var body : CharacterBody2D
@export var sprite : Sprite2D
@export var movementComponent : MovementComponent
@export var player_speed : float
@export var healthComponent : HealthComponent
@export var block_damage_reduction : float
@export var attack_sprite : AnimatedSprite2D
@export var attack_hibox_area : Area2D
@export var attack_damage : float

@onready var parry_cooldown : Timer = $parryCD
@onready var attack_cooldown : Timer = $attackCD

var currently_blocking : bool = false

func block(is_blocking : bool) -> void:
	
	if is_blocking == true and currently_blocking == false:
		if parry_cooldown.is_stopped():
			currently_blocking = true
			movementComponent.speed /= 2
			healthComponent.damage_reduction = 0.0
			sprite.self_modulate = Color.BLUE
			await get_tree().create_timer(0.1).timeout
			healthComponent.damage_reduction = block_damage_reduction
			sprite.self_modulate = Color.SKY_BLUE
	elif is_blocking == false and currently_blocking == true:
		currently_blocking = false
		movementComponent.speed = player_speed
		healthComponent.damage_reduction = 1.0
		sprite.self_modulate = Color.WHITE
		parry_cooldown.start()
	pass

func attack() -> void:
	if currently_blocking == true: return
	if not attack_hibox_area: return
	if not attack_cooldown.is_stopped(): return
	
	var mouse_position = body.get_global_mouse_position()
	attack_sprite.global_position = body.global_position + mouse_position.normalized() * 100
	attack_sprite.rotation = body.get_angle_to(mouse_position)
	attack_sprite.play("default")
	attack_cooldown.start()
	
	for i in attack_hibox_area.get_overlapping_bodies():
		print(attack_hibox_area.get_overlapping_bodies())
		if i.is_in_group("enemy"):
			if i.find_child("healthComponent"):
				var HC = i.find_child("healthComponent")
				healthComponent.deal_damage(HC, attack_damage)
	pass
