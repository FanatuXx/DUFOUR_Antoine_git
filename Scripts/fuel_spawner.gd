extends Marker2D
class_name FuelSpawner

## The fuel spawner is in charge of spawning fuel when launching the game, but also when the character reach the side of the screen (to "fake" a new scene)

## Scene elements
@onready var new_zone_limit: NewZoneLimit = %NewZoneLimit
@onready var hud: HUD = %HUD
@onready var character: Character = %Character


## Parameters 
@export var fuels: Array[PackedScene]


## Runtime
var game_is_launched: bool = false 
var margin: float = 30.0
var top_margin: float = 100.0
var screen: Rect2


## Signal
signal on_fuel_created(new_hole: Hole)


## BUILT-IN FUNCTIONS
func _ready() -> void:
	screen = get_viewport_rect()
	connect_callbacks()

	
## CUSTOM FUNCTIONS
func connect_callbacks() -> void:
	new_zone_limit.on_character_going_out_of_screen.connect(renew_fuel.call_deferred)
	hud.request_start_game.connect(start_game)

# Clear fuel & create a new one
func renew_fuel() -> void:
	clear_fuel()
	spawn_new_fuel(fuels.pick_random())
		
# Spawn fuel in the main scene
func spawn_new_fuel(scene_to_spawn: PackedScene) -> void:
	if (game_is_launched):
		var new_fuel: Fuel = scene_to_spawn.instantiate() as Fuel
		if (not new_fuel):
			print("Scene type not correct, should be: new_fuel")
			return

		if (new_fuel is Fuel):
			add_child(new_fuel)
		
		new_fuel.global_position.x = randf_range(screen.position.x + margin, screen.end.x - margin)
		
		on_fuel_created.emit(new_fuel)
	
# Clear fuel from the scene
func clear_fuel() -> void:
	if (game_is_launched && get_child_count() > 0):
		for child in get_children():
			child.queue_free()
			
func start_game() -> void:
	game_is_launched = true
	renew_fuel()
