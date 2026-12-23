extends Hole
class_name BlackHole

## Signal
signal on_character_entered_black_hole(character: Node)

## SIGNAL FUNCTIONS
func _on_body_entered(body: Node2D) -> void:
	if (body is Character):
		on_character_entered_black_hole.emit()
