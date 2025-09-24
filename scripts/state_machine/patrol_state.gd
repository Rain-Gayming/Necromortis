class_name PatrolState
extends State 

@export var patrol_timer: Timer
@export var has_run := false 
@export var entity_manager: EntityManager 

func run() -> void:
	if not has_run:
		patrol_timer.start()
		has_run = true 

func _on_patrol_timer_timeout() -> void:
	patrol_timer.stop()
	has_run = false 
	get_new_patrol_state()

signal get_patrol_position(entity)
func get_new_patrol_state():
	get_patrol_position.emit(entity_manager)
	get_parent().swap_state(FollowState)
	# print(entity_manager.name + " has new target of " + entity_manager.target.name)
