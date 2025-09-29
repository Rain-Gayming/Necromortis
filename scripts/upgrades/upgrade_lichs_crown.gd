@tool
class_name UpgradeLichsCrown
extends Upgrade

@export var spell_dmg_buff: float
@export var spell_cost_buff: float
@export var spell_range_buff: float

func trigger(player_manager: PlayerManager):
	player_manager.spell_dmg_buff += spell_dmg_buff
	player_manager.spell_cost_buff += spell_cost_buff
	player_manager.spell_range_buff += spell_range_buff 

func get_description() -> String:

	var description = "A crown of an old lich,
		+ [d] damage
		- [c] spell cost
		+ [r] base spell range" 

	description = description.replace("[d]", str(spell_dmg_buff))
	description = description.replace("[c]", str(spell_cost_buff))
	description = description.replace("[r]", str(spell_cost_buff))
	
	upgrade_description = description
	return description
