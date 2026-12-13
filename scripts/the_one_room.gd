extends Node2D

@onready var TT := $TutorialTommy
@onready var GG := $GeneralGin
@onready var AA := $AltitudeAnte
@onready var VV := $VersusVenus
@onready var PP := $PoisonPluto
#@onready var RR := $RobotROB
#@onready var DD := $DaintyDaisy
#@onready var CC := $CavalierCandy
#@onready var BB := $BlobbyBlobfish
#@onready var I := $INGRID

@onready var demon_lord_array : Array[CharacterBody2D] = [
	TT,
	GG,
	AA,
	VV,
	PP #,
	#RR,
	#DD,
	#CC,
	#BB,
	#I
]

@onready var flash_screen : ScreenFlash = $flashScreen

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#SignalBus.end_of_game.emit()
	for lord in demon_lord_array:
		if lord != TT:
			print(lord)
			lord.visible = false
			lord.process_mode = Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.


func _on_dialogue_component_summon() -> void:
	for lord in demon_lord_array:
		if lord != TT:
			flash_screen.flash(self)
			lord.process_mode = Node.PROCESS_MODE_INHERIT
			SignalBus.play_audio.emit("res://assets/sfx/1794_button-click-60.wav")
			lord.visible = true
			await get_tree().create_timer(0.7).timeout
	
	SignalBus.summon_done.emit()
	pass # Replace with function body.
