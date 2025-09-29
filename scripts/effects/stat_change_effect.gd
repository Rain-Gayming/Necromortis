class_name StatChangeEffect 
extends Effect

@export var effects_main_stat: bool
@export var main_stat: EnumManager.MainStat 

func trigger(target_entity_manager: EntityManager, from_entity_manager: EntityManager): 
	var final_min_magnitude= -min_magnitude if min_neg else min_magnitude
	var final_max_magnitude = -max_magnitude if max_neg else max_magnitude
	var change = round(randf_range(final_min_magnitude, final_max_magnitude))
	
	change += from_entity_manager.spell_dmg_buff

	if effects_main_stat:
		target_entity_manager.stat_manager.damage_main_stat(main_stat, change)
