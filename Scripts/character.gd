extends CharacterBody2D
class_name Character

## Scene elements
@onready var sprite_2d: Sprite2D = $Sprite2D


## Parameters
@export var speed: float = 100.0
@export var rotation_speed: float = 2
@export var margin: float = 30
var direction: float = -1
var rotation_direction: float = 0.0
var screen: Rect2
var is_alive: bool = true
var game_is_launched: bool = false 


##BUILT-IN FUNCTIONS
func _ready() -> void:
	screen = get_viewport_rect() ## Get game screen
	

func _process(delta: float) -> void:
	if (game_is_launched):
		speed += delta ## Make the character move faster over time

func _physics_process(delta: float) -> void:
	if (is_alive):
		velocity = transform.x * 1 * speed # Set velocity to make the character move right (x axis & 1), based on speed value
		
		if (game_is_launched):
			get_input() # Get input(s) pressed 
			
		rotation += rotation_direction * rotation_speed * delta # Allow to change direction of the character, based on the the input (left or right) and rotation_speed value
		
		move_and_slide() # Move the body based on velocity

		# When the character reaches the end of the screen, its position is set to the oppoiste side (top <-> down & left <-> right) 
		if (position.x >= screen.end.x + 20): 
			position.x = screen.position.x + margin # I add (or subtract) 1 to be sure not to fall in an infinite loop of setting the position to the opposite side
			
		if (position.x <= screen.position.x - 20):
			position.x = screen.end.x - margin
			
		if (position.y <= screen.position.y - 20):
			position.y = screen.end.y - margin 
			
		if (position.y >= screen.end.y + 20):
			position.y = screen.position.y + margin


## CUSTOM FUNCTIONS 
# Assign rotation_direction based on input	
func get_input():
	rotation_direction = Input.get_axis("ui_left", "ui_right") # Set rotation_direction to -1 if left is pressed, and 1 if right is pressed
	

	
	
	
	



		
	
		

		
		
