extends Node

## Scene elements
@onready var character: Character = %Character
@onready var hole_spawner: HoleSpawner = %HoleSpawner

## Parameters
var black_hole: BlackHole 
var white_hole: WhiteHole

## BUILT-IN FUNCTIONS
# Assign first black & white holes to the corresponding variables when launching the game + connect callbacks
func _ready() -> void:
	connect_callbacks()
	for child in hole_spawner.get_children():
		on_hole_created(child)
	
## CUSTOM FUNCTIONS
# Connect to signal events
func connect_callbacks() -> void:
	hole_spawner.on_hole_created.connect(on_hole_created)
	
# Set character's position to white hole's position in the main scene
func on_character_entered_black_hole() -> void:
	character.position = white_hole.global_position

# Assign the new black & white holes to the corresponding variables + connect black hole callback
func on_hole_created(new_hole: Hole) -> void:
	if new_hole is BlackHole:
		black_hole = new_hole
		black_hole.on_character_entered.connect(on_character_entered_black_hole)
	else:
		white_hole = new_hole
