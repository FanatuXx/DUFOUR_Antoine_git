extends Marker2D
class_name HoleSpawner

## The hole spawner is in charge of spawning a black hole & a white hole when launching the game, but also when the character reach the side of the screen (to "fake" a new scene)

## Scene elements
@onready var new_zone_limit: NewZoneLimit = %NewZoneLimit
@onready var hud: HUD = %HUD
@onready var character: Character = %Character

## Parameters 
@export var black_holes: Array[PackedScene]
@export var white_holes: Array[PackedScene]
@export var distance_from_: float = 0.0

## Runtime
var distance_between_holes: float
var white_hole_is_closer: bool = false
var game_is_launched: bool = false 
var screen: Rect2 
var mid_screen_x: float
var mid_screen_y: float


## Signal
signal on_hole_created(new_hole: Hole)


## BUILT-IN FUNCTIONS
func _ready() -> void:
	connect_callbacks()
	set_viewport_size_based_variables()
	spawn_new_hole(black_holes.pick_random())
	spawn_new_hole(white_holes.pick_random())
	
	
## CUSTOM FUNCTIONS
func connect_callbacks() -> void:
	get_tree().root.size_changed.connect(on_viewport_size_changed)
	new_zone_limit.on_character_going_out_of_screen.connect(renew_holes.call_deferred)
	hud.request_start_game.connect(start_game)

# Clear black & whites holes & create new ones
func renew_holes() -> void:
	clear_holes()
	spawn_new_hole(black_holes.pick_random())
	spawn_new_hole(white_holes.pick_random())
		
# Create either a black or a white hole, and execute renew_holes if the distance between them is too short
func spawn_new_hole(scene_to_spawn: PackedScene) -> void:
	var new_hole: Hole = scene_to_spawn.instantiate() as Hole
	
	if (not new_hole):
		print("Scene type not correct, should be: new_hole")
		return

	if (new_hole is Hole):
		add_child(new_hole)

	var margin := new_hole.margin 
	var top_margin := new_hole.top_margin
	
	if (game_is_launched == false):
		new_hole.global_position.x = randf_range(screen.position.x + margin, screen.end.x - margin)
		
		if (new_hole is BlackHole):
			new_hole.global_position.y = character.position.y
			
		if (new_hole is WhiteHole):
			if (get_child(0).global_position.y > 324):
				new_hole.position.y = get_child(0).position.y - randf_range(margin * 2, margin * 4)
			else:
				new_hole.position.y = get_child(0).position.y + randf_range(margin * 2, margin * 4)
	
	else :			
		# During runtime, set holes based on character position just before teleporting it 
		# to be sure the black hole would always be next to character when changing screen, and the white hole far away
		match character.character_position_on_screen:
			character.PartOfScreen.BOTTOM_RIGHT:
				if (new_hole is BlackHole):
					new_hole.global_position.x = randf_range(mid_screen_x, screen.end.x - margin)	
					new_hole.global_position.y = randf_range(mid_screen_y, screen.end.y - margin)
				if (new_hole is WhiteHole):
					new_hole.global_position.x = randf_range(screen.position.x + margin, mid_screen_x)	
					new_hole.global_position.y = randf_range(screen.position.y + top_margin, mid_screen_y)

			character.PartOfScreen.BOTTOM_LEFT:
				if (new_hole is BlackHole):
					new_hole.global_position.x = randf_range(screen.position.x + margin, mid_screen_x)	
					new_hole.global_position.y = randf_range(mid_screen_y, screen.end.y - margin)
				if (new_hole is WhiteHole):
					new_hole.global_position.x = randf_range(mid_screen_x, screen.end.x - margin)	
					new_hole.global_position.y = randf_range(screen.position.y + top_margin, mid_screen_y)
					
			character.PartOfScreen.TOP_RIGHT:
				if (new_hole is BlackHole):
					new_hole.global_position.x = randf_range(mid_screen_x, screen.end.x - margin)	
					new_hole.global_position.y = randf_range(screen.position.y + top_margin, mid_screen_y)
				if (new_hole is WhiteHole):
					new_hole.global_position.x = randf_range(screen.position.x + margin, mid_screen_x)	
					new_hole.global_position.y = randf_range(mid_screen_y, screen.end.y - margin)
					
			character.PartOfScreen.TOP_LEFT:
				if (new_hole is BlackHole):
					new_hole.global_position.x = randf_range(screen.position.x + margin, mid_screen_x)	
					new_hole.global_position.y = randf_range(screen.position.y + top_margin, mid_screen_y)
				if (new_hole is WhiteHole):
					new_hole.global_position.x = randf_range(mid_screen_x, screen.end.x - margin)	
					new_hole.global_position.y = randf_range(mid_screen_y, screen.end.y - margin)
		
	if (get_child_count() > 1):
		distance_between_holes = get_child(0).position.distance_to(get_child(1).position)
			
		if (distance_between_holes < 400):
			renew_holes()
			return 
	
	on_hole_created.emit(new_hole)
	
# Clear all holes from the scene
func clear_holes() -> void:
	for child in get_children():
		if (child is Hole):
			child.free() ## I had to change queue.free() to free() because my spawn_new_hole was called 3 times instead of 2
			
func start_game() -> void:
	game_is_launched = true
	

func set_viewport_size_based_variables() -> void:
	screen = character.screen
	mid_screen_x = character.mid_screen_x
	mid_screen_y = character.mid_screen_y
	

## SIGNAL FUNCTIONS
func on_viewport_size_changed() -> void:
	await get_tree().process_frame # Wait next frame to be sure the new values had been set in character 
	set_viewport_size_based_variables()
