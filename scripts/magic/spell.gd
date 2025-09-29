class_name Spell
extends Resource 

@export_group("Spell Info")
@export var spell_name: String
@export var spell_icon: Texture2D

@export_group("Spell Stats")
@export var spell_cost: float
@export var is_homing: bool
@export var speed: float
@export var effects: Array[Effect]


func calculate_mana_cost() -> int:
	var total_cost = 0
	
	for effect in effects:

		var base_cost = effect.base_effect.base_cost 

		if base_cost < 1:
			base_cost = 1

		var cost = (((abs(effect.min_magnitude) + abs(effect.max_magnitude)) * effect.effect_duration * base_cost + (effect.effect_range * base_cost)))
		
		if cost < base_cost:
			cost = base_cost


		if effect.activation == EnumManager.EffectActivation.Target:
			cost = cost * 1.25
		
		total_cost = total_cost + floor(cost)
	

	return total_cost 
