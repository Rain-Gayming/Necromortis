class_name ContainerSpell
extends QuickSlotable

@export var spell: Spell

func quickslot_used(player_manager: EntityManager):
	super(player_manager)
	player_manager.combat_manager.current_spell = spell
