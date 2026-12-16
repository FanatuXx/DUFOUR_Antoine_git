extends Node

## Scene elements
@onready var character: Character = %Character
@onready var hole_spawner: HoleSpawner = %HoleSpawner
@onready var new_zone_limit: NewZoneLimit = %NewZoneLimit

## Parameters
var black_hole: BlackHole 
var white_hole: WhiteHole

## BUILT-IN FUNCTIONS
# Assign first black & white holes to the corresponding variables when launching the game + connect callbacks
func _ready() -> void:
	black_hole = hole_spawner.get_child(0) 
	white_hole = hole_spawner.get_child(1) 
	connect_callbacks()
	
## CUSTOM FUNCTIONS
# Connect to signal events
func connect_callbacks():
	black_hole.on_character_entered.connect(on_character_entered_black_hole)
	new_zone_limit.on_character_entered.connect(on_character_entered_new_zone)
	
# Set character's position to white hole's position in the main scene
func on_character_entered_black_hole():
	character.position = white_hole.global_position

# Assign the new black & white holes to the corresponding variables
func on_character_entered_new_zone():
	black_hole = hole_spawner.get_child(0) 
	white_hole = hole_spawner.get_child(1) 
	
