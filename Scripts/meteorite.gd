extends Area2D
class_name Meteorite

## Scene elements
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@export_range(0.0, 45.0, 0.5, "degrees") var spread_angle: float = 30.0 # degrees


## Parameters
@export var speed: float = 100.0
@export var margin: float = 30.0
@export var score: int = 10
var spawner: MeteoriteSpawner
var screen: Rect2
var lifespan: float = 10.0

## Signal
signal on_collision_with_character_entered()


##Runtime
var fall_direction: Vector2


##BUILT-IN FUNCTIONS
func _ready() -> void:
	screen = get_viewport_rect()
	spawner = get_parent()
	set_random_diagonal_direction()
	auto_destroy_after_lifespan()
	
	
func _physics_process(delta: float) -> void:
	move_meteorite(delta)
	

## CUSTOM FUNCTIONS
func on_collision():
	audio_stream_player_2d.play()
	set_physics_process(false)
	visible = false
	await audio_stream_player_2d.finished
	queue_free()

func move_meteorite(delta: float):
	global_position += speed * delta * fall_direction
	
func set_random_diagonal_direction():
	var half_spread: float = deg_to_rad(spread_angle)
	if (spawner.position.y < screen.position.y):
		print("from spawner up")
		fall_direction = Vector2.DOWN.rotated(randf_range(-half_spread, half_spread))
		rotation = Vector2.DOWN.angle_to(fall_direction)
	elif (spawner.position.y > screen.end.y):
		print("from spawner down")
		fall_direction = Vector2.UP.rotated(randf_range(-half_spread, half_spread))
		rotation = Vector2.UP.angle_to(fall_direction) + 135
		
func auto_destroy_after_lifespan():
	await get_tree().create_timer(lifespan).timeout
	queue_free()
	

## SIGNAL FUNCTIONS
func _on_body_entered(body: Node2D) -> void:
	if (body is Character):
		on_collision_with_character_entered.emit()
		on_collision()
		
	
	
