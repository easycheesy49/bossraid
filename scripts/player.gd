extends CharacterBody2D

@onready var movementComponent : MovementComponent = $movementComponent
@onready var actionComponent : ActionComponent = $actionComponent
@onready var healthComponent : HealthComponent = $healthComponent

@onready var sprite : AnimatedSprite2D = $playerSprite2D
@onready var healthbar : TextureProgressBar = $playerHealthbar
@onready var iFrameTimer : Timer = $iFrameTimer
@onready var attack_sprite : AnimatedSprite2D = $attackAnimatedSprite
@onready var attack_sprite_area : Area2D = $attackAnimatedSprite/Area2D

const attack_damage : float = 999.0
const block_damage_reduction : float = 0.5
const max_health : float = 100.0
const SPEED = 400.0
#const JUMP_VELOCITY = -400.0

func _ready() -> void:
	#sprite.play()
	readyMovementComponent()
	readyActionComponent()
	readyHealthComponent()

func _physics_process(delta: float) -> void:
	
	if get_tree().paused == false:
		if Input.is_anything_pressed():
			if Input.is_action_pressed("block"):
				#print("block")
				actionComponent.block(true)
			if !Input.is_action_pressed("block"):
				actionComponent.block(false)
			
			if Input.is_action_just_pressed("attack"):
				#aim_attack_sprite()
				actionComponent.attack()
				pass
			
			if Input.is_action_just_pressed("talk"):
				SignalBus.start_dialogue.emit()
			
			if Input.is_action_just_pressed("ui_right"):
				sprite.flip_h = false
			elif Input.is_action_just_pressed("ui_left"):
				sprite.flip_h = true
		else:
			actionComponent.block(false)
	
	
	
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#print(direction)	
	if direction != Vector2.ZERO:
		sprite.play()
		movementComponent.direction = direction.normalized()
		movementComponent.set_velocity()
		if velocity:

			move_and_slide()
			return
	else: sprite.pause()



func readyMovementComponent() -> void:
	movementComponent.body = self
	movementComponent.speed = SPEED

func readyActionComponent() -> void:
	actionComponent.body = self
	actionComponent.sprite = sprite
	actionComponent.movementComponent = movementComponent
	actionComponent.player_speed = SPEED
	actionComponent.healthComponent = healthComponent
	actionComponent.block_damage_reduction = block_damage_reduction
	actionComponent.attack_sprite = attack_sprite
	actionComponent.attack_hibox_area = attack_sprite_area
	actionComponent.attack_damage = attack_damage

func readyHealthComponent() -> void:
	healthComponent.body = self
	healthComponent.max_health = max_health
	healthComponent.sprite = sprite
	healthComponent.self_modulate = Color.WHITE
	healthComponent.healthbar = healthbar
	healthComponent.iFrameTimer = iFrameTimer
	
	
	healthComponent.initialize_health()
