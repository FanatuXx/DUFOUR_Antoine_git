extends Marker2D
class_name MeteoriteSpawner

## The meteorite spawner is in charge of spawning meteorites every x seconds

## Scene elements
@onready var spawn_timer: Timer = $SpawnTimer


## Parameters
@export var scene_to_spawn: PackedScene

## Signal
signal on_meteorite_created(new_meteorite: Meteorite)


## CUSTOM FUNCTIONS 
func spawn_one_meteorite(scene_to_spawn: PackedScene)-> void:
	var new_meteorite: Meteorite = scene_to_spawn.instantiate() as Meteorite
	if (not new_meteorite):
		print("Incorrect scene type")
		return
	
	new_meteorite.speed = randf_range(100.0, 200.0)
	
	var screen: Rect2 = get_viewport_rect()
	
	add_child(new_meteorite)
	
	var margin := new_meteorite.margin
	new_meteorite.global_position.x = randf_range(screen.position.x + margin, screen.end.x - margin)
	
	on_meteorite_created.emit(new_meteorite)

func start_spawning()-> void:
	spawn_timer.start()

func stop_timer()-> void:
	spawn_timer.stop()
	
func clear_meteorites() -> void:
	for child in get_children():
		if (child is Meteorite):
			child.queue_free()

func clear_and_stop() -> void:
	clear_meteorites()
	stop_timer()
	
	
## SIGNAL FUNCTIONS
func _on_spawn_timer_timeout() -> void:
	if (scene_to_spawn == null):
		print("Scene needed in the meteorite spawner")
		return
		
	spawn_one_meteorite(scene_to_spawn)
	
