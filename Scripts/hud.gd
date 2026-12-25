extends CanvasLayer
class_name HUD

## Scene elements
@onready var label_timer: Label = %LabelTimer
@onready var label_lives: Label = %LabelLives
@onready var button_start: Button = %ButtonStart
@onready var button_credits: Button = %ButtonCredits
@onready var button_quit: Button = %ButtonQuit
@onready var game_over_audio: AudioStreamPlayer = $GameOverAudio
@onready var progress_bar_fuel: ProgressBar = %ProgressBarFuel
@onready var label_fuel: Label = %LabelFuel
@onready var panel_credits: Panel = %PanelCredits
@onready var panel_game_over: Panel = %PanelGameOver
@onready var label_reason: Label = %LabelReason
@onready var game_name: Control = %GameName
@onready var animation_player: AnimationPlayer = $GameName/AnimationPlayer



## Runtime
var seconds: int = 0
var minutes: int = 0
var time_start: int = 0
var elapsed_time: int = 0
var scale_up: bool = true


## Signal
signal request_start_game


## BUILT-IN FUNCTIONS
func _ready() -> void:
	time_start = (int)(Time.get_unix_time_from_system())
	animation_player.play("scale_game_name")
	
func _process(delta: float) -> void:
	elapsed_time = (int)(Time.get_unix_time_from_system() - time_start)
	minutes = elapsed_time / 60 	#Modulo doesn't seems to work here -> I tried minutes = elapsed_time % 60
	seconds = elapsed_time - minutes * 60
	update_timer()

## CUSTOM FUNCTIONS
func update_timer() -> void:
	if (minutes < 10):
		if(seconds < 10):
			label_timer.text = "TIMER: 0%d:0%d" %[minutes, seconds]
		else:
			label_timer.text = "TIMER: 0%d:%d" %[minutes, seconds]
	else:
		if (seconds < 10):
			label_timer.text = "TIMER: %d:0%d" %[minutes, seconds]
		else:
			label_timer.text = "TIMER: %d:%d" %[minutes, seconds]
	
func update_life(new_life: int, max_lives: int = 3) -> void:
	label_lives.text = "LIVES: %d/%d" %[new_life, max_lives]
	
func update_fuel(new_fuel: float) -> void:
	progress_bar_fuel.value = clampf(new_fuel, 0, 100)
	
func update_game_over_reason(reason: String) -> void:
	label_reason.text = reason


	
func on_game_over() -> void:
	button_start.text = "RESTART"
	button_start.visible = true
	button_credits.visible = true
	button_quit.visible = true
	panel_game_over.visible = true
	label_timer.visible = false
	label_lives.visible = false 
	label_fuel.visible = false 
	progress_bar_fuel.visible = false
	game_over_audio.play()	
	
func hide_credits() -> void:
	panel_credits.visible = false
	button_credits.visible = false 
	
func show_in_game_hud() -> void:
	label_timer.visible = true
	label_lives.visible = true 
	label_fuel.visible = true 
	progress_bar_fuel.visible = true
	
	
## SIGNAL FUNCTIONS
func _on_button_start_pressed() -> void:
	button_start.visible = false
	panel_game_over.visible = false
	request_start_game.emit()
	hide_credits()
	button_quit.visible = false
	game_name.visible = false
	animation_player.stop()
	show_in_game_hud()
	time_start = Time.get_unix_time_from_system()
	
func _on_button_credits_pressed() -> void:
	panel_credits.visible = !panel_credits.visible
	
func _on_button_quit_pressed() -> void:
	get_tree().quit()
