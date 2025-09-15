class_name ContainerUI
extends Node

@export var item_slots: Array[Control]
@export var background_slots: Array[TextureRect]
@export var selected_slot_texture: Texture2D
@export var slot_texture: Texture2D



func _ready() -> void:
	for child in $slots.get_children(): 
		if child is ContainerSlot:
			child.slot_id = item_slots.size()	
			item_slots.append(child)
			print(child.slot_id)

func update_slot(id: int, item: ContainerItem):
	item_slots[id].item_in_slot = item
	item_slots[id].update_ui()



func slot_pressed(slot_id: int) -> void:
	for slot in background_slots:
		slot.texture = slot_texture

	background_slots[slot_id].texture = selected_slot_texture
	print("bwa")
