extends "res://scripts/enemy_placeholder.gd"

@onready var dashTimer : Timer = $dashTimer

const speed := 500

var can_dash := true
var enraged := true

func _physics_process(delta: float) -> void:
	if can_dash == true:
		dash_attack()
		can_dash = false
		dashTimer.start()
	if not dashTimer.is_stopped():
		move_and_slide()

func dash_attack() -> void:
	for i in get_tree().get_nodes_in_group("player"):
		var player = i as CharacterBody2D
		var player_position = player.global_position
		velocity = global_position.direction_to(player_position).normalized() * speed
		#var tween = create_tween()
		#collision_layer = 2
		#tween.tween_property(self, "global_position", player_position, 0.5).set_trans(Tween.TRANS_EXPO)
		pass
	pass


func _on_dash_timer_timeout() -> void:
	collision_layer = 1
	can_dash = true
	pass # Replace with function body.
