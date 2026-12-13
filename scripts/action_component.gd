class_name ActionComponent
extends Node

var can_hurt : bool = false

@export var body : CharacterBody2D
@export var sprite : AnimatedSprite2D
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
var currently_unblocking : bool = false

var currently_attacking : bool = false

func _ready() -> void:
	SignalBus.summon_done.connect(attack_enable)

func block(is_blocking : bool) -> void:
	if is_blocking == true:
		parry()
		pass
	elif is_blocking != true:
		unblock()
	pass

func parry() -> void:
	currently_unblocking = false
	
	if currently_parrying == true: return
	if not parry_cooldown.is_stopped(): return
	#print("parry")
	currently_parrying = true
	
	movementComponent.speed = player_speed / 2
	block_damage_reduction = 0.0
	healthComponent.damage_reduction = block_damage_reduction
	#healthComponent.self_modulate = Color.YELLOW
	sprite.self_modulate = Color.BLUE
	await get_tree().create_timer(20.0/60.0).timeout
	if currently_unblocking != true:
		then_block()
	pass

func then_block() -> void:
	currently_blocking = true
	#print("block")
	block_damage_reduction = 0.4
	healthComponent.damage_reduction = block_damage_reduction
	#healthComponent.self_modulate = Color.SKY_BLUE
	sprite.self_modulate = Color.SKY_BLUE

func unblock() -> void:
	if currently_parrying != true: return
	
	if currently_blocking == true:
		#print("dodge")
		currently_unblocking = true
		healthComponent.self_modulate = Color.WHITE
		sprite.self_modulate = Color.WHITE
		movementComponent.speed = player_speed
		block_damage_reduction = 1.0
		healthComponent.damage_reduction = block_damage_reduction
		currently_blocking = false
		currently_parrying = false
		parry_cooldown.start()
	pass

func attack() -> void:
	if currently_blocking == true: return
	if not attack_hibox_area: return
	if not attack_cooldown.is_stopped(): return
	if currently_attacking == true: return
	
	currently_attacking = true
	
	var mouse_position = body.get_local_mouse_position()
	attack_sprite.global_position = body.global_position + body.get_local_mouse_position().normalized() * 100
	attack_sprite.look_at(mouse_position.normalized() * 1000)
	attack_sprite.visible = true
	attack_sprite.play("default")
	attack_cooldown.start()
	SignalBus.play_audio.emit("res://assets/sfx/2098_whoosh-05.wav")
	var already_hit_enemies := []
	
	while attack_sprite.is_playing():
		for i in attack_hibox_area.get_overlapping_bodies():
			#print(i)
			#print(attack_hibox_area.get_overlapping_bodies())
			if i.is_in_group("enemy") and not already_hit_enemies.has(i):
				if i.find_child("healthComponent"):
					already_hit_enemies.append(i)
					var HC = i.find_child("healthComponent")
					if can_hurt == true:
						healthComponent.deal_damage(HC, attack_damage)
		await get_tree().create_timer(0.1).timeout
		#print("timeout")
	
	attack_sprite.visible = false
	currently_attacking = false
	pass

func attack_enable() -> void:
	can_hurt = true
