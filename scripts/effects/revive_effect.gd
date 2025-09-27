class_name ReviveEffect
extends Effect

@export_group("Revive")
@export var turns_target: bool

func trigger(entity_manager: EntityManager): 
	super(entity_manager)
	entity_manager.stat_manager.revive()
	entity_manager.combat_manager.is_hostile = !turns_target
