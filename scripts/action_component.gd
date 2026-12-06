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
@onready var parry_to_block_cooldown : Timer = $parryToBlockCD
@onready var attack_cooldown : Timer = $attackCD

var currently_parrying : bool = false
var currently_blocking : bool = false
var currently_attacking : bool = false

func block(is_blocking : bool) -> void: # SPAGHETTI FORGETTI, Rework this.
	if is_blocking == true and currently_blocking == false:
		if parry_cooldown.is_stopped() and parry_to_block_cooldown.is_stopped():
			parry_cooldown.start()
			currently_blocking = true
			movementComponent.speed /= 2
			healthComponent.damage_reduction = 0.0
			sprite.self_modulate = Color.BLUE
			parry_to_block_cooldown.start()
			await parry_to_block_cooldown.timeout
			healthComponent.damage_reduction = block_damage_reduction
			sprite.self_modulate = Color.SKY_BLUE
			healthComponent.self_modulate = Color.SKY_BLUE
			if not currently_blocking:
				movementComponent.speed = player_speed
				healthComponent.damage_reduction = 1.0
				sprite.self_modulate = Color.WHITE
				healthComponent.self_modulate = Color.WHITE
	elif is_blocking == false and currently_blocking == true:
		currently_blocking = false
		movementComponent.speed = player_speed
		healthComponent.damage_reduction = 1.0
		sprite.self_modulate = Color.WHITE
		healthComponent.self_modulate = Color.WHITE
	pass

func attack() -> void:
	if currently_blocking == true: return
	if not attack_hibox_area: return
	if not attack_cooldown.is_stopped(): return
	if currently_attacking == true: return
	
	currently_attacking = true
	
	var mouse_position = body.get_local_mouse_position()
	attack_sprite.global_position = body.global_position + mouse_position.normalized() * 100
	attack_sprite.look_at(mouse_position)
	attack_sprite.visible = true
	attack_sprite.play("default")
	attack_cooldown.start()
	
	for i in attack_hibox_area.get_overlapping_bodies():
		#print(attack_hibox_area.get_overlapping_bodies())
		if i.is_in_group("enemy"):
			if i.find_child("healthComponent"):
				var HC = i.find_child("healthComponent")
				healthComponent.deal_damage(HC, attack_damage)
	
	await attack_sprite.animation_finished
	attack_sprite.visible = false
	currently_attacking = false
	pass
