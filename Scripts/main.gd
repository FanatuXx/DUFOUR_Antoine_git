extends Node
class_name Main

## Main game script

const MAX_LIFE: int = 3 
const MAX_FUEL: float = 100.0

## Scene elements
@onready var character: Character = %Character
@onready var hole_spawner: HoleSpawner = %HoleSpawner
@onready var hud: HUD = $HUD
@onready var meteorite_spawner: MeteoriteSpawner = $MeteoriteSpawner
@onready var meteorite_spawner_2: MeteoriteSpawner = $MeteoriteSpawner2
@onready var fuel_spawner: FuelSpawner = $FuelSpawner
@onready var new_zone_limit: NewZoneLimit = %NewZoneLimit
@onready var audio_stream_playing: AudioStreamPlayer2D = $AudioStreamPlaying
@onready var audio_stream_game_over: AudioStreamPlayer2D = $AudioStreamGameOver
@onready var top_limit: Area2D = %TopLimit
@onready var left_limit: Area2D = %LeftLimit
@onready var bottom_limit: Area2D = %BottomLimit
@onready var right_limit: Area2D = %RightLimit


## Runtime
var black_hole: BlackHole 
var white_hole: WhiteHole
var game_is_launched: bool = false
var character_starting_point: Vector2 = Vector2(193.0, 543.0)
var games_played: int = 0
var screen: Rect2
var mid_screen_x: float
var mid_screen_y: float
var margin: float = 30.0

	
var life_nb: int = 3:
	set = set_life
	
var fuel: float = 100:
	set = set_fuel
		

## BUILT-IN FUNCTIONS
# Assign first black & white holes to the corresponding variables when launching the game + connect callbacks
func _ready() -> void:
	connect_callbacks()
	get_tree().root.size_changed.emit() # I do that to be sure the screen size depend variable have the correct values when lauching the game, 
										# to prevent cases where player resize the screen before arriving in the main scene
	for child in hole_spawner.get_children():
		on_hole_created(child)
		
func _process(delta: float) -> void:
	if (game_is_launched == true && character.is_alive):
		fuel -= 4 * delta 
	
	
## CUSTOM FUNCTIONS
# Connect to signal events
func connect_callbacks() -> void:
	get_tree().root.size_changed.connect(on_viewport_size_changed)
	hole_spawner.on_hole_created.connect(on_hole_created)
	meteorite_spawner.on_meteorite_created.connect(on_meteorite_created)
	meteorite_spawner_2.on_meteorite_created.connect(on_meteorite_created)
	fuel_spawner.on_fuel_created.connect(on_fuel_created)
	hud.request_start_game.connect(start_game)
	
# Set character's position to white hole's position in the main scene
func teleport_to_white_hole() -> void:
	character.position = white_hole.global_position

# Assign the new black & white holes to the corresponding variables + connect black hole callback
func on_hole_created(new_hole: Hole) -> void:
	if new_hole is BlackHole:
		black_hole = new_hole
		black_hole.on_character_entered_black_hole.connect(teleport_to_white_hole)
	else:
		white_hole = new_hole
		
# Connect meteorite callback
func on_meteorite_created(meteorite: Meteorite) -> void:
	meteorite.on_meteorite_collision_with_character.connect(reduce_character_life)
	
func reduce_character_life() -> void:
	life_nb -= 1
	if (life_nb == 0):
		trigger_game_over()
	
func on_fuel_created(fuel_scene: Fuel) -> void:
	fuel_scene.on_character_entered_fuel.connect(add_fuel)
	
func add_fuel() -> void:
	fuel += 20

func start_game() -> void:
	init_variables()
	
	if(games_played > 0):
		hole_spawner.renew_holes()
		
	meteorite_spawner.start_spawning()
	meteorite_spawner_2.start_spawning()
	hole_spawner.game_is_launched = true
	game_is_launched = true
	character.game_is_launched = true
	character.speed = 150.0
	character.visible = true
	character.is_alive = true
	
	if (games_played > 0):
		character.position = character_starting_point
		character.rotation = 0.0
	
	if (audio_stream_game_over.playing == true):
		audio_stream_game_over.stop()
		
	if (audio_stream_playing.playing == false):
		audio_stream_playing.play()

func trigger_game_over() -> void:
	meteorite_spawner.clear_and_stop()
	meteorite_spawner_2.clear_and_stop()
	hole_spawner.game_is_launched = false
	set_game_over_reason()
	hud.on_game_over()
	character.is_alive = false
	character.visible = false
	games_played += 1
	
	audio_stream_playing.stop()
	audio_stream_game_over.play()
	
func init_variables() -> void:
	life_nb = MAX_LIFE
	fuel = MAX_FUEL

func set_life(value: int) -> void:
	life_nb = value
	if (hud):
		hud.update_life(value, MAX_LIFE)
	if (value <= 0):
		trigger_game_over()
		
func set_fuel(value: float) -> void:
	fuel = min(value, MAX_FUEL)
	if (hud):
		hud.update_fuel(value)
	if (value <= 0):
		trigger_game_over()

func set_game_over_reason() -> void:
	if (fuel <= 0):
		hud.update_game_over_reason("you ran out of fuel... you idiot")
	elif (life_nb == 0):
		hud.update_game_over_reason("you shouldn't kiss asteroids, you know...")
		
	
func set_viewport_size_based_variables() -> void:
	screen = character.screen
	mid_screen_x = character.mid_screen_x
	mid_screen_y = character.mid_screen_y
	
func set_out_of_screen_areas_position():
	top_limit.position = Vector2(mid_screen_x, screen.position.y - margin)
	left_limit.position = Vector2(screen.position.x - margin, mid_screen_y)
	bottom_limit.position = Vector2(mid_screen_x, screen.end.y + margin)
	right_limit.position = Vector2(screen.end.x + margin, mid_screen_y)


## SIGNAL FUNCTIONS
func on_viewport_size_changed() -> void:
	await get_tree().process_frame # Wait next frame to be sure the new values had been set in character 
	set_viewport_size_based_variables()
	set_out_of_screen_areas_position()
