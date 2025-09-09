class_name ContainerSlot
extends Node

@export var item_in_slot: ContainerItem
@export var slot_icon: TextureRect
@export var slot_amount: Label

func update_ui():
	slot_icon.texture = item_in_slot.item.item_icon

	if item_in_slot.amount <= 1:
		slot_amount.visible = false
	else:
		slot_amount.visible = true
		print(item_in_slot.amount)
		slot_amount.text = var_to_str(item_in_slot.amount)
