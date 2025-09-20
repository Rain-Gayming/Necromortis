class_name StateMachine
extends Node

@export_group("References")
@export var sprite: AnimatedSprite2D

@export_group("States")
@export var current_state: State
@export var states: Array[State]


func _process(_delta: float) -> void:
	current_state.run()


func swap_state(next_state: Script):
	if current_state and current_state.get_script() == next_state:
		return

	for state in states:
		if state.get_script() == next_state:
			current_state = state
			print("swapping state")	
			return


func _on_state_timer_timeout() -> void:
	print(current_state)
