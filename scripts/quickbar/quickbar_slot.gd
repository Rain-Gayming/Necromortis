class_name QuickBarSlot
extends Node

@export var player_manager: EntityManager 
@export var slottable: QuickSlotable
@export var slot_icon: TextureRect

func _ready() -> void:
	slot_icon.hide()
	if slottable is ContainerSpell:
		slot_icon.show()
		slot_icon.texture = slottable.spell.spell_icon

func clicked():
	if not slottable:
		return

	slottable.quickslot_used(player_manager)	
