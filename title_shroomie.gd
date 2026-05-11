extends Sprite2D

func _on_new_game_pressed():
	GameManager.new_game()

func _on_load_game_pressed():
	GameManager.load_game()

func _on_quit_pressed():
	get_tree().quit()
