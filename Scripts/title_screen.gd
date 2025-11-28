extends Control



func _on_play_pressed():
	get_tree().change_scene_to_file("res://Scenes/Levels/level_1.tscn")


func _on_exit_pressed():
	get_tree().quit()


func _on_back_pressed():
	get_tree().change_scene_to_file("res://Scenes/Levels/title_screen.tscn")


func _on_instructions_pressed():
	get_tree().change_scene_to_file("res://Scenes/Levels/instructions.tscn")


func _on_credits_pressed():
	get_tree().change_scene_to_file("res://Scenes/Levels/credits.tscn")
