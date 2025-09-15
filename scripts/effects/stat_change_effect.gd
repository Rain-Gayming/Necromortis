class_name StatChangeEffect 
extends Effect

@export var effects_main_stat: bool
@export var main_stat: EnumManager.MainStat 

func trigger(entity_manager: EntityManager): 
	super(entity_manager)

	var strength = randi_range(min_magnitude, max_magnitude)
	
	if effects_main_stat:
		entity_manager.damage_main_stat(main_stat, strength)
