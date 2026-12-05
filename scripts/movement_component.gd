class_name MovementComponent
extends Node

@export var body : CharacterBody2D
@export var speed : float
@export var direction : Vector2

func set_velocity() -> void:
	if not body: return
	if not speed: return
	if not direction: return
	
	var velocity = direction * speed
	body.velocity = velocity
