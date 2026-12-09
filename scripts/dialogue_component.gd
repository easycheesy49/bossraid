class_name DialogueComponent
extends Node

signal dialogue_continue
signal summon

@export var body : CharacterBody2D
@export var dialogue_sprite : Texture2D

@onready var dialogueBox : Control = %dialogue_control_node
@onready var textLabel : Label = %dialogue_text
@onready var dialogueCD : Timer = $dialogueTimer
@onready var talkCD : Timer = $talkTimer

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("talk"):
		dialogue_continue.emit()

func start_dialogue(dialogueLines : PackedStringArray) -> void:
	
	if not talkCD.is_stopped(): return
	
	textLabel.text = ""
	
	var tween = create_tween()
	tween.tween_property(dialogueBox, "modulate", Color.WHITE, 0.3)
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
		
		textLabel.text = ""
		var line_array = decompose_line(line)
		dialogueCD.wait_time = line_array.size() * 0.01983 # (average wpm, I'd guess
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

func decompose_line(line : String) -> PackedStringArray:
	var character_array = line.split("",false)
	return character_array
