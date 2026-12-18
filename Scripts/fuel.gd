extends Area2D
class_name Fuel

## Scene elements
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


## Signal
signal on_character_entered_fuel()


## SIGNAL FUNCTIONS
func _on_body_entered(body: Node2D) -> void:
	if (body is Character):
		audio_stream_player_2d.play()
		visible = false
		await audio_stream_player_2d.finished
		queue_free()
		on_character_entered_fuel.emit()
