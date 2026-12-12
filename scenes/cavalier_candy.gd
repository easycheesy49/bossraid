extends "res://scripts/enemy_placeholder.gd"


const SPEED = 300.0

# ADD PROJECTILES!

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#print(direction)
	
	if direction != Vector2.ZERO:
		#sprite.play()
		velocity = SPEED * direction.normalized()
		if velocity:
			move_and_slide()
			return
