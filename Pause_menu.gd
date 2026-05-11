extends Control

func _ready():
	visible = false
	
func _input(event):
	if event.is_action_pressed("pause_resume"):
		_on_resume_button_pressed()
	if event.is_action_pressed("pause_quit"):
		_on_quit_button_pressed()
	if event.is_action_pressed("pause"):
		get_tree().paused = !get_tree().paused
		visible = get_tree().paused

func _on_resume_button_pressed():
	get_tree().paused = false
	visible = false  

func _on_quit_button_pressed():
	get_tree().quit()
