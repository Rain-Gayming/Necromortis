@tool
class_name UpgradeWizardsWand
extends Upgrade

@export var spell_dmg_buff: float
@export var spell_cost_buff: float

func trigger(player_manager: PlayerManager):
	player_manager.spell_dmg_buff += spell_dmg_buff
	player_manager.spell_cost_buff += spell_cost_buff
	print(player_manager.spell_dmg_buff)

func get_description() -> String:

	var description = "The wand of a long dead wizard,
		+ [d] damage
		- [c] spell cost" 

	description = description.replace("[d]", str(spell_dmg_buff))
	description = description.replace("[c]", str(spell_cost_buff))
	
	upgrade_description = description
	return description
