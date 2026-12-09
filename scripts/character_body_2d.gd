extends CharacterBody2D

@onready var dialogueComponent : DialogueComponent = $dialogueComponent

#const dialogue_sprite_path := "res://assets/icon.svg"

const dialogueLines : PackedStringArray = [
	"This is a test line.",
	"Something Something lorem ipsum.",
	"End dialogue line."
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass_on_dialogue_component()
	pass # Replace with function body.

func pass_on_dialogue_component() -> void:
	dialogueComponent.body = self
	#dialogueComponent.dialogue_sprite = load(dialogue_sprite_path)
	pass


func _on_dialogue_area_2d_dialogue_start() -> void:
	dialogueComponent.start_dialogue(dialogueLines)
	pass # Replace with function body.
