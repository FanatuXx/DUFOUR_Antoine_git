extends CharacterBody2D
class_name Character

enum PartOfScreen { TOP_LEFT, TOP_RIGHT, BOTTOM_LEFT, BOTTOM_RIGHT }

## Scene elements
@onready var sprite_2d: Sprite2D = $Sprite2D

## Parameters
@export var speed: float
@export var rotation_speed: float = 2
@export var margin: float = 30


## RUNTIME
var direction: float = -1
var rotation_direction: float = 0.0
var is_alive: bool = true
var game_is_launched: bool = false 
var character_position_on_screen: PartOfScreen
var screen: Rect2
var mid_screen_x: float
var mid_screen_y: float


##BUILT-IN FUNCTIONS
func _ready() -> void:
	connect_callbacks()
	set_viewport_size_based_variables()
	speed = 150.0
	
func _process(delta: float) -> void:
	if (game_is_launched):
		speed += delta # Make the character move faster over time
		
func _physics_process(delta: float) -> void:
	if (is_alive):
		velocity = transform.x * 1 * speed # Set velocity to make the character move right (x axis & 1), based on speed value
		
		if (game_is_launched):
			get_input() # Get input(s) pressed 
			
		rotation += rotation_direction * rotation_speed * delta # Allow to change direction of the character, based on the the input (left or right) and rotation_speed value
		
		move_and_slide() # Move the body based on velocity
		
		get_character_position_on_screen() # Set character_position_on_screen variable

		# When the character reaches the end of the screen, its position is set to the oppoiste side (top <-> down & left <-> right) 
		if (position.x >= screen.end.x + margin): 
			position.x = screen.position.x + margin # I add (or subtract) 1 to be sure not to fall in an infinite loop of setting the position to the opposite side
			
		if (position.x <= screen.position.x - margin):
			position.x = screen.end.x - margin
			
		if (position.y <= screen.position.y - margin):
			position.y = screen.end.y - margin 
			
		if (position.y >= screen.end.y + margin):
			position.y = screen.position.y + margin


## CUSTOM FUNCTIONS 
func connect_callbacks() -> void:
	get_tree().root.size_changed.connect(on_viewport_size_changed) # Allow to recognize when the window is resized

# Assign rotation_direction based on input	
func get_input():
	rotation_direction = Input.get_axis("ui_left", "ui_right") # Set rotation_direction to -1 if left is pressed, and 1 if right is pressed
	
# Set character_position_on_screen variable
func get_character_position_on_screen():
	if (position.x < mid_screen_x && position.y < mid_screen_y):
		character_position_on_screen = PartOfScreen.TOP_LEFT
		
	elif (position.x > mid_screen_x && position.y < mid_screen_y):
		character_position_on_screen = PartOfScreen.TOP_RIGHT
		
	elif (position.x < mid_screen_x && position.y > mid_screen_y):
		character_position_on_screen = PartOfScreen.BOTTOM_LEFT
	
	elif (position.x > mid_screen_x && position.y > mid_screen_y):
		character_position_on_screen = PartOfScreen.BOTTOM_RIGHT
		
func on_viewport_size_changed() -> void:
	set_viewport_size_based_variables()

func set_viewport_size_based_variables() -> void:
	screen = get_viewport_rect()
	mid_screen_x = screen.end.x / 2
	mid_screen_y = screen.end.y / 2


	



		
	
		

		
		
