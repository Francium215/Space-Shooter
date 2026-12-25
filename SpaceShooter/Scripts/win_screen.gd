extends Control


var level_selector: PackedScene = load("res://SpaceShooter/Scenes/UI_Menus/level_selector.tscn")

func _ready():
	$CenterText/VBoxContainer/Score.text = $CenterText/VBoxContainer/Score.text + str(Global.score)
	$CenterText/VBoxContainer/WinType.text = Global.objective_type

func _input(event):
	if event.is_action_pressed('retry'):
		Global.score = 0
		Global.broken_meteors = 0
		Global.objective_type = ""
		Global.meteor_type.clear()
		get_tree().change_scene_to_packed(level_selector)

func _on_close_game_pressed() -> void:
	get_tree().quit()
