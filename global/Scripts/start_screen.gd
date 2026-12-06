extends Control

func _on_close_game_pressed() -> void:
	get_tree().quit()

func _on_platformer_pressed() -> void:
	get_tree().change_scene_to_file("res://Platformer/Scenes/platformer_level_1.tscn")

func _on_shooter_pressed() -> void:
	get_tree().change_scene_to_file("res://SpaceShooter/Scenes/level.tscn")
