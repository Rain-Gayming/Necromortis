extends Node

@export var is_in_game: bool
@export var is_game_paused: bool

func _ready() -> void:
	SignalManager.toggle_pause.connect(game_paused)

func game_paused():
	is_game_paused = !is_game_paused	
	if is_game_paused:
		Engine.time_scale = 0
	else:
		Engine.time_scale = 1
