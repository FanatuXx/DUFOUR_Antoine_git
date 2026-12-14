extends Node2D
class_name NewZoneLimit

# Signal
signal on_character_entered(character: Node)



	
func load_new_zone(body: Node2D):
	if (body is Character):
		on_character_entered.emit(body)


func _on_up_limit_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_left_limit_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_down_limit_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_right_limit_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
