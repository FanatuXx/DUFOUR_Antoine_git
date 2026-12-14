extends Marker2D
class_name HoleSpawner

## The hole spawner is in charge of spawning a black hole & a white hole when launching the game, but also when the character reach the side of the screen (to "fake" a new scene)

## Parameters 
@export var black_holes: Array[PackedScene]
@export var white_holes: Array[PackedScene]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
