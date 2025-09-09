class_name ContainerSlot
extends Node

@export var slot_icon: TextureRect
@export var item_in_slot: ContainerItem


func update_ui():
	slot_icon.texture = item_in_slot.item.item_icon
