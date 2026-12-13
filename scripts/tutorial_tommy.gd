extends CharacterBody2D

@onready var dialogueComponent : DialogueComponent = $dialogueComponent

@onready var healthComponent : HealthComponent = $healthComponent

@onready var sprite : AnimatedSprite2D = $Sprite2D
@onready var healthbar : TextureProgressBar = $enemyHealthbar
@onready var hitboxArea : Area2D = $hitboxArea
@onready var aTimer : Timer = $timescaleTimer
@onready var crank : TextureProgressBar = $timescaleTimer/TextureProgressBar

@onready var spacetext : Label = $pressSpaceOnMe

const max_health : float = 999999999.0

var speechDone : bool = false

#const dialogue_sprite_path := "res://assets/icon.svg"

const dialogueLines : PackedStringArray = [
	#"/crank",
	#"/summon",
	"Welcome to the Tutorial, player.",
	"I suppose you're playing...",
	"...to slay the Five Demon Lords...",
	"And my duty is to give you basic training.",
	"Use the WASD keys to move around.",
	"Press shift to block.",
	"When you're deep blue, you're parrying.",
	"That negates all damage.",
	"After that, you're blocking.",
	"That trades speed for damage resistance.",
	"Click to attack with your sword.",
	"You got that?",
	"Now, I suppose you're off to slay our kind...",
	"...have your fun...",
	"...and beat this game.",
	"Did you think we were going to let you...",
	"...survive the tutorial?",
	"...",
	"No.",
	"/crank",
	"Crank!",
	"Speed up time!",
	"Bring the future here!",
	"/summon"
]

const dialogue_lines2 : PackedStringArray = [
	"Well...",
	"I'll give you credit.",
	"You beat every one of us...",
	"EXCEPT FOR ME! HAHA!",
	"I'M A TRAINING DUMMY! I'm IMMORTAL!",
	"Wait...",
	"...why do I feel kind of...",
	"/disintegrate",
	"...dusty?",
	"The crank...time's moving too fast!",
	"I'M AGING TO DUST!",
	"NOOO!!!!!"
]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	healthbar.visible = false
	hitboxArea.process_mode = Node.PROCESS_MODE_DISABLED
	
	sprite.play()
	SignalBus.summon_done.connect(summon_done)
	SignalBus.end_of_game.connect(end_of_game)
	pass_on_dialogue_component()
	readyHealthComponent()
	pass # Replace with function body.


func _process(delta: float) -> void:
	if hitboxArea.monitoring == true:
		var bodies_in_hitbox = hitboxArea.get_overlapping_bodies()
		for body in bodies_in_hitbox:
			if body.is_in_group("player"):
				if body.find_child("healthComponent"):
					healthComponent.deal_damage(body.find_child("healthComponent"), 5)


func pass_on_dialogue_component() -> void:
	dialogueComponent.body = self
	dialogueComponent.sprite = sprite
	dialogueComponent.crank = crank
	#dialogueComponent.dialogue_sprite = load(dialogue_sprite_path)
	pass

func readyHealthComponent() -> void:
	healthComponent.body = self
	healthComponent.max_health = max_health
	healthComponent.sprite = sprite
	healthComponent.self_modulate = sprite.self_modulate
	healthComponent.healthbar = healthbar
	print("initializing health for enemy")
	healthComponent.initialize_health()

func _on_dialogue_area_2d_dialogue_start() -> void:
	var tween = create_tween()
	tween.tween_property(spacetext, "self_modulate", Color.TRANSPARENT, 0.5)
	if speechDone != true:
		dialogueComponent.start_dialogue(dialogueLines)
		print("done")
		pass # Replace with function body.

func summon_done() -> void:
	healthbar.visible = true
	speechDone = true
	hitboxArea.process_mode = Node.PROCESS_MODE_INHERIT
	await get_tree().create_timer(2.5).timeout
	hitboxArea.monitoring = true
	pass

func end_of_game() -> void:
	dialogueComponent.start_dialogue(dialogue_lines2)

func _exit_tree() -> void:
	aTimer.stop()
	Engine.time_scale = 1
