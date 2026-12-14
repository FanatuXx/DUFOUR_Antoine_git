extends Node

#Scene elements
@onready var character: Character = %Character
@onready var black_hole: BackHole = $BlackHole
@onready var white_hole: Area2D = $WhiteHole

func _ready() -> void:
	connect_callbacks()
	
func connect_callbacks():
	black_hole.on_character_entered.connect(on_character_entered_black_hole)
	
func on_character_entered_black_hole(character: Character):
	character.position = white_hole.position
	
