extends Node
@onready var players: Node2D = $"../Players"

@onready var player_1: CharacterBody2D = $"../Players/PlatformerPlayer1"
@onready var player_2: CharacterBody2D = $"../Players/PlatformerPlayer2"
@onready var player_3: CharacterBody2D = $"../Players/PlatformerPlayer3"
@onready var player_4: CharacterBody2D = $"../Players/PlatformerPlayer4"

var what_player: int = 1
var has_changed_player: bool = false

func _process(_delta: float) -> void:
	has_changed_player = false


func help():
	print("Help")
	#this is currently the test to make sure collision with the checkpoint works.

func change_player():
	if has_changed_player:
		return
	has_changed_player = true
	what_player += 1
	if what_player == 1:
		player_1.can_move = true
		player_2.can_move = false
		player_3.can_move = false
		player_4.can_move = false
	elif what_player == 2:
		player_1.can_move = false
		player_2.can_move = true
	elif what_player == 3:
		player_2.can_move = false
		player_3.can_move = true
	elif what_player == 4:
		player_3.can_move = false
		player_4.can_move = true
	elif what_player == 5:
		player_1.can_move = true
		player_2.can_move = true
		player_3.can_move = true
		player_4.can_move = true
		what_player = 0
	
