class_name StateMachine
extends Node

@export_group("References")
@export var sprite: AnimatedSprite2D
@export var entity_manager: EntityManager

@export_group("States")
@export var current_state: State
@export var states: Array[State]

func _ready():
	swap_state(IdleState)

func _process(_delta: float) -> void:
	if entity_manager.stat_manager.is_dead:
		return
	
	current_state.run()


func swap_state(next_state: Script):
	if current_state and current_state.get_script() == next_state:
		return

	for state in states:
		if state.get_script() == next_state:
			current_state = state
			# print("swapping state: " + state.name)	
			return


func _on_state_timer_timeout() -> void:
	pass
	# print("current state is: " + current_state.name)
