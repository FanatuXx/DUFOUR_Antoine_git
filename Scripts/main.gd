extends Node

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

## Parameters
var black_hole: BlackHole 
var white_hole: WhiteHole
var game_is_launched: bool = false
var character_starting_point: Vector2 = Vector2(193.0, 543.0)
var games_played: int = 0

## Runtime		
var life_nb: int = 3:
	set = set_life
	
var fuel: float = 100:
	set = set_fuel
		

## BUILT-IN FUNCTIONS
# Assign first black & white holes to the corresponding variables when launching the game + connect callbacks
func _ready() -> void:
	connect_callbacks()
	for child in hole_spawner.get_children():
		on_hole_created(child)
		
func _process(delta: float) -> void:
	if (game_is_launched == true && character.is_alive):
		fuel -= delta*3
	
	
## CUSTOM FUNCTIONS
# Connect to signal events
func connect_callbacks() -> void:
	hole_spawner.on_hole_created.connect(on_hole_created)
	meteorite_spawner.on_meteorite_created.connect(on_meteorite_created)
	meteorite_spawner_2.on_meteorite_created.connect(on_meteorite_created)
	fuel_spawner.on_fuel_created.connect(on_fuel_created)
	hud.request_start_game.connect(start_game)
	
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
		
# Connect meteorite callback
func on_meteorite_created(meteorite: Meteorite) -> void:
	meteorite.on_collision_with_character_entered.connect(on_character_entered_meteorite)
	
func on_character_entered_meteorite():
	life_nb -= 1
	if (life_nb == 0):
		trigger_game_over()
	
func on_fuel_created(fuel_scene: Fuel) -> void:
	fuel_scene.on_character_entered_fuel.connect(on_character_entered_fuel)
	
func on_character_entered_fuel():
	fuel += 20

func start_game():
	init_variables()
	
	if(games_played > 0):
		hole_spawner.renew_holes()
		
	fuel_spawner.clear_fuel()
	meteorite_spawner.start_spawning()
	meteorite_spawner_2.start_spawning()
	hole_spawner.game_is_launched = true
	fuel_spawner.game_is_launched = true
	game_is_launched = true
	character.game_is_launched = true
	character.speed = 100.0
	character.visible = true
	character.is_alive = true
	
	if (games_played > 0):
		character.position = character_starting_point
		character.rotation = 0.0
	
	if (audio_stream_game_over.playing == true):
		audio_stream_game_over.stop()
		
	if (audio_stream_playing.playing == false):
		audio_stream_playing.play()

func trigger_game_over():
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
	
func init_variables():
	life_nb = MAX_LIFE
	fuel = MAX_FUEL

func set_life(value: int):
	life_nb = value
	if (hud):
		hud.update_life(value, MAX_LIFE)
	if (value <= 0):
		trigger_game_over()
		
func set_fuel(value: float):
	fuel = min(value, MAX_FUEL)
	if (hud):
		hud.update_fuel(value)
	if (value <= 0):
		trigger_game_over()

func set_game_over_reason():
	if (fuel <= 0):
		hud.update_game_over_reason("you ran out of fuel... idiot")
	elif (life_nb == 0):
		hud.update_game_over_reason("you shouldn't kiss asteroids, you know...")
