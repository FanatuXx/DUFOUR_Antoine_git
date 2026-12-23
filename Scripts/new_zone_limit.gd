extends Node2D
class_name NewZoneLimit

## Signal
signal on_character_going_out_of_screen(character: Node)


## CUSTOM FUNCTIONS
func detect_character_out_of_screen(body: Node2D) -> void:
	if (body is Character):
		on_character_going_out_of_screen.emit()


## SIGNAL FUNCTIONS
func _on_top_limit_body_entered(body: Node2D) -> void:
	detect_character_out_of_screen(body)

func _on_left_limit_body_entered(body: Node2D) -> void:
	detect_character_out_of_screen(body)

func _on_bottom_limit_body_entered(body: Node2D) -> void:
	detect_character_out_of_screen(body)

func _on_right_limit_body_entered(body: Node2D) -> void:
	detect_character_out_of_screen(body)
