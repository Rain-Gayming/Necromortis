class_name ContainerSpell
extends QuickSlotable

@export var spell: Spell

func quickslot_used(player_manager: PlayerManager):
	super(player_manager)
	player_manager.player_combat_manager.current_spell = spell
