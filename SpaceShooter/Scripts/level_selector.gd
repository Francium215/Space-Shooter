extends Control

func destroy_meteors():
	get_tree().change_scene_to_file("res://SpaceShooter/Scenes/level.tscn")
	Global.objective_type = "All Meteors Destroyed!"
func survive_time():
	get_tree().change_scene_to_file("res://SpaceShooter/Scenes/level.tscn")
	Global.objective_type = "You Survived!"

func _on_all_meteors_pressed() -> void:
	destroy_meteors()
	Global.meteor_type.append("All")

func _on_blue_meteors_pressed() -> void:
	destroy_meteors()
	Global.meteor_type.append("Blue")

func _on_red_meteors_pressed() -> void:
	destroy_meteors()
	Global.meteor_type.append("Red")

func _on_green_meteors_pressed() -> void:
	destroy_meteors()
	Global.meteor_type.append("Green")

func _on_orange_meteors_pressed() -> void:
	destroy_meteors()
	Global.meteor_type.append("Orange")

func _on_timer_blue_pressed() -> void:
	survive_time()
	Global.meteor_type.append("Blue")
