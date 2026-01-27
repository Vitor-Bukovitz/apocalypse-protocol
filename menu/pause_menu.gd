class_name  PauseMenu

extends Control

func _ready() -> void:
	hide()
#
func _input(event: InputEvent) -> void:
	# Toggle pause when Escape is pressed
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()

func toggle_pause() -> void:
	visible = not visible
	get_tree().paused = visible # Stop/Start the game logic
	
	if visible:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED



func _on_resume_button_pressed() -> void:
	hide()
	get_tree().paused = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _on_quit_button_pressed() -> void:
	get_tree().quit()
