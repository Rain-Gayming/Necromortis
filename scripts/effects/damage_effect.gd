class_name DamageMainEffect
extends Effect

@export var main_stat: EnumManager.MainStat 

func trigger(entity_manager: EntityManager): 
	super(entity_manager)

	var strength = randi_range(min_magnitude, max_magnitude)
	entity_manager.damage_main_stat(main_stat, strength)
