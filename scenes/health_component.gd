class_name HealthComponent
extends Node

@export var body : CharacterBody2D
@export var max_health : int
@export var current_health : int

func initialize_health() -> void:
	if not body: return
	current_health = max_health
	
	pass

func deal_damage() -> void:
	pass

func take_damage() -> void:
	pass

func die() -> void:
	pass
