extends Control
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var is_paused
func _ready():
	$AnimationPlayer.play("RESET")
	hide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		toggle_pause()

func toggle_pause() -> void:
	is_paused = !is_paused
	get_tree().paused = is_paused
	if is_paused:
		show()
		animation_player.play("blur")
	else: 
		animation_player.play_backwards("blur")
		await animation_player.animation_finished
		hide()

func _on_resume_pressed() -> void:
	toggle_pause()

func _on_restart_pressed() -> void:
	toggle_pause()
	get_tree().reload_current_scene()

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_main_menu_pressed() -> void:
	toggle_pause()
	get_tree().change_scene_to_file("res://global/Scenes/start_screen.tscn")
