extends "res://scripts/tutorial_tommy.gd"

@onready var timer := $timescaleTimer

var current_crank : float = 1

var current_crank_number : int



func _init() -> void:
	SignalBus.summon_done.connect(timer_start)


func _crank(num : float) -> void:
	current_crank += num
	Engine.time_scale = current_crank
	@warning_ignore("narrowing_conversion")
	current_crank_number = (current_crank - 1) * 10/2


func timer_start() -> void:
	timer.start()
	pass

func _on_timescale_timer_timeout() -> void:
	if current_crank_number < 12: _crank(0.2)
	pass # Replace with function body.
