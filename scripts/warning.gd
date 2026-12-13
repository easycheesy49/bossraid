extends Sprite2D

@onready var ice_boom := $ice_boom
@onready var area := $ice_boom/Area2D

func _ready() -> void:
	SignalBus.start_avalanche.connect(attackAvalanche)

func attackAvalanche():
	await get_tree().create_timer(1.0).timeout
	self_modulate = Color.TRANSPARENT
	ice_boom.visible = true
	area.monitoring = true
	ice_boom.play()
	await get_tree().create_timer(1.0).timeout
	visible = false
	self_modulate = Color.WHITE
	ice_boom.visible = false
	area.monitoring = false
	pass
