class_name DialogueComponent
extends Node

signal dialogue_continue
signal summon

@export var body : CharacterBody2D
@export var sprite : AnimatedSprite2D
@export var dialogue_sprite : Texture2D

@onready var dialogueBox : Control = %dialogue_control_node
@onready var textLabel : Label = %dialogue_text
@onready var dialogueCD : Timer = $dialogueTimer
@onready var talkCD : Timer = $talkTimer
@onready var crank : TextureProgressBar

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("talk"):
		dialogue_continue.emit()

func start_dialogue(dialogueLines : PackedStringArray) -> void:
	
	if not talkCD.is_stopped(): return
	
	textLabel.text = ""
	
	var tween = create_tween()
	tween.tween_property(dialogueBox, "modulate", Color.WHITE, 0.3)
	if is_inside_tree():
		get_tree().paused = true
	
	await tween.finished
	
	for line in dialogueLines:
		
		if line == "/break":
			break
		elif line == "/summon":
			summon.emit()
			var tween3 = create_tween()
			tween3.tween_property(dialogueBox, "modulate", Color.TRANSPARENT, 0.3)
			await SignalBus.summon_done
			break
		elif line == "/crank":
			var player = get_tree().get_first_node_in_group("player") as CharacterBody2D
			crank.reparent(player)
			crank.visible = true
			var tween3= create_tween()
			tween3.tween_property(crank, "global_position", player.global_position + Vector2(-30, -125), 1)
			line = ""
		elif line == "/disintegrate":
			var newTween = create_tween()
			newTween.tween_property(sprite, "self_modulate", Color.BLACK, 10.0)
			line = "..."
			newTween.connect("finished", dustTweenFinished)
		textLabel.text = ""
		var line_array = decompose_line(line)
		if not line_array.is_empty():
			dialogueCD.wait_time = 0.01
		for i in line_array:
			textLabel.text = str(textLabel.text, i)
			await get_tree().create_timer(0.01).timeout
		dialogueCD.start()
		await dialogueCD.timeout
		await dialogue_continue
	
	var tween2 = create_tween()
	tween2.tween_property(dialogueBox, "modulate", Color.TRANSPARENT, 0.3)
	
	get_tree().paused = false
	talkCD.start()
	
	pass

func dustTweenFinished() -> void:
	if sprite: sprite.sprite_frames.clear("default")
	SignalBus.play_audio.emit("res://assets/sfx/1824_fart-03.mp3")
	sprite.self_modulate = Color.WHITE
	sprite.sprite_frames.add_frame("default", load("res://assets/dust.png"))
	await get_tree().create_timer(3.0).timeout
	get_tree().change_scene_to_file("res://scenes/game_victory_screen.tscn")

func decompose_line(line : String) -> PackedStringArray:
	var character_array = line.split("",false)
	
	return character_array
