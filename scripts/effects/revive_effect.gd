class_name ReviveEffect
extends Effect

@export_group("Revive")
@export var turns_target: bool

func trigger(target_entity_manager: EntityManager, from_entity_manager: EntityManager): 
	target_entity_manager.stat_manager.revive()
	target_entity_manager.combat_manager.is_hostile = !turns_target
	
