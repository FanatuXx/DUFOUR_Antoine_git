extends CharacterBody2D
class_name Character

## Scene elements
@onready var sprite_2d: Sprite2D = $Sprite2D

## Parameters
@export var speed: float = 100.0
@export var rotation_speed: float = 2
var direction: float = -1
var rotation_direction: float = 0.0

func get_input():
	rotation_direction = Input.get_axis("ui_left", "ui_right") ## Set rotation_direction to -1 if left is pressed, and 1 if right is pressed
	
	
func _process(delta: float) -> void:
	speed += delta ## Make the character move faster over time

func _physics_process(delta: float) -> void:
	velocity = transform.x * 1 * speed ## Set velocity to make the character move right (x axis & 1), based on speed value
	get_input() ## Get input(s) pressed 
	rotation += rotation_direction * rotation_speed * delta ## Allow to change direction of the character, based on the the input (left or right) and rotation_speed value
	move_and_slide() ## Move the body based on velocity

	

		
	
		

		
		
















# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
