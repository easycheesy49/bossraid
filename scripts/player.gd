extends CharacterBody2D

@onready var movementComponent : MovementComponent = $movementComponent
@onready var actionComponent : ActionComponent = $actionComponent
@onready var healthComponent : HealthComponent = $healthComponent

const max_health : int = 100

const SPEED = 300.0
#const JUMP_VELOCITY = -400.0

func _ready() -> void:
	readyMovementComponent()
	

func _physics_process(delta: float) -> void:
	
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#print(direction)
	
	if direction != Vector2.ZERO:
		movementComponent.direction = direction.normalized()
		movementComponent.set_velocity()
	else:
		movementComponent.direction = Vector2.ZERO
		movementComponent.set_velocity()
	
	if velocity != Vector2.ZERO:
		move_and_slide()
	## Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta
#
	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
#
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
#
	#move_and_slide()


func readyMovementComponent() -> void:
	movementComponent.body = self
	movementComponent.speed = SPEED

func readyActionComponent() -> void:
	actionComponent.body = self
	actionComponent.movementComponent = movementComponent

func readyHealthComponent() -> void:
	healthComponent.body = self
	healthComponent.max_health = max_health
