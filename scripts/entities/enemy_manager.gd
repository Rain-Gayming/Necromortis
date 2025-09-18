class_name EnemyManager
extends EntityManager 

@export var attack_range: float
@export var interactable_loot: Area2D 
func _process(_delta: float) -> void:
	collider.disabled = is_dead
	
	var distance_to_target = position.distance_to(entity.agent.target_position) 
	print(distance_to_target)	
	if distance_to_target < attack_range:
		combat_manager.attack()
	else:
		combat_manager.stop_attacking()	

func die():
	super()
	interactable_loot.process_mode = Node.PROCESS_MODE_ALWAYS

func revive():
	super()
	interactable_loot.process_mode = Node.PROCESS_MODE_DISABLED
