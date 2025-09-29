class_name EnemyStatManager
extends StatManager

@export var stat_object: EntityStats
@export var state_machine: StateMachine
func _ready() -> void:
	base_health = stat_object.max_health
	super()

func die():
	super()
	if state_machine.current_state == CastingState:
		state_machine.current_state.cast_timer.stop()
	state_machine.swap_state(DeadState)
	if entity_manager.spawned_from != null:
		entity_manager.spawned_from.enemy = null
