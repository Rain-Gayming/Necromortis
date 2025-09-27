class_name StatChangeEffect 
extends Effect

@export var effects_main_stat: bool
@export var main_stat: EnumManager.MainStat 

func trigger(entity_manager: EntityManager): 
	super(entity_manager)

	var final_min_magnitude= -min_magnitude if min_neg else min_magnitude
	var final_max_magnitude = -max_magnitude if max_neg else max_magnitude
	var change = round(randf_range(final_min_magnitude, final_max_magnitude))
	
	if effects_main_stat:
		entity_manager.stat_manager.damage_main_stat(main_stat, change)
