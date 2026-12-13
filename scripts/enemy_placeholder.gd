extends CharacterBody2D

@onready var healthComponent : HealthComponent = $healthComponent

@onready var sprite : AnimatedSprite2D = $Sprite2D
@onready var healthbar : TextureProgressBar = $enemyHealthbar
@onready var hitboxArea : Area2D = $hitboxArea

const max_health : float = 200.0

func _ready() -> void:
	SignalBus.summon_done.connect(play_animation)
	readyHealthComponent()
	

func readyHealthComponent() -> void:
	healthComponent.body = self
	healthComponent.max_health = max_health
	healthComponent.sprite = sprite
	healthComponent.self_modulate = sprite.self_modulate
	healthComponent.healthbar = healthbar
	print("initializing health for enemy")
	healthComponent.initialize_health()
	#add_to_group("dead")

func _process(delta: float) -> void:
	var bodies_in_hitbox = hitboxArea.get_overlapping_bodies()
	for body in bodies_in_hitbox:
		if body.is_in_group("player"):
			if body.find_child("healthComponent"):
				healthComponent.deal_damage(body.find_child("healthComponent"), 9.0)

func play_animation() -> void:
	if not sprite.animation.is_empty():
		sprite.play()
