extends Node2D
class_name NewZoneLimit

## Signal
signal on_character_going_out_of_screen
signal on_character_going_up
signal on_character_going_left
signal on_character_going_down
signal on_character_going_right
 

## SIGNAL FUNCTIONS
func _on_top_limit_body_entered(body: PhysicsBody2D) -> void:
	if (body is Character):
		on_character_going_up.emit()
		on_character_going_out_of_screen.emit()

func _on_left_limit_body_entered(body: PhysicsBody2D) -> void:
	if (body is Character):
		on_character_going_left.emit()
		on_character_going_out_of_screen.emit()

func _on_bottom_limit_body_entered(body: PhysicsBody2D) -> void:
	if (body is Character):
		on_character_going_down.emit()
		on_character_going_out_of_screen.emit()

func _on_right_limit_body_entered(body: PhysicsBody2D) -> void:	
	if (body is Character):
		on_character_going_right.emit()
		on_character_going_out_of_screen.emit()
