class_name ContainerUI
extends Node

@export var item_slots: Array[Control]

func _ready() -> void:
	for child in get_child(1).get_children(true):
		if child is ContainerSlot:
			item_slots.append(child)

func update_slot(id: int, item: ContainerItem):
	item_slots[id].item_in_slot = item
	item_slots[id].update_ui()
