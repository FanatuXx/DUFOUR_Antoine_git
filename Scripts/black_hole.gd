extends Area2D
class_name BackHole

signal on_character_entered(character: Node)

func _on_body_entered(body: Node2D) -> void:
	if (body is Character):
		on_character_entered.emit(body)
