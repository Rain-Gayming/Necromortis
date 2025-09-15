class_name ItemContainer
extends Node

@export var items_in_container: Array[ContainerItem]
@export var container_ui: ContainerUI
@export var max_items: int = 30

func add_item(item_to_add: ContainerItem) -> bool:

	# if it cant stack add it to a new slot
	if not item_to_add.item.can_stack:
		add_new_item(item_to_add)
		return true
	
	# if the inventory has the item add it to the amount
	for item in items_in_container:
		if item.item.item_name == item_to_add.item.item_name:

			# if the items have conflicting effects add it to a new slot
			if not compare_effects(item, item_to_add):
				add_new_item(item_to_add)	
				return false


			add_existing_item(item, item_to_add)
			return true

	# if all else fails add a new slot
	add_new_item(item_to_add)
	return true

func add_new_item(item_to_add: ContainerItem):

	# if the amount of items in the container is equal to the max stop adding the item
	if items_in_container.size() >= max_items:
		return false 

	container_ui.update_slot(items_in_container.size(), item_to_add)
	items_in_container.append(item_to_add)

func add_existing_item(to_add_to:ContainerItem, item_to_add: ContainerItem):
	to_add_to.amount = to_add_to.amount + item_to_add.amount 

	for slot in container_ui.item_slots:
		if slot.item_in_slot == to_add_to:
			slot.update_ui()
	
	return

func compare_effects(item_a: ContainerItem, item_b: ContainerItem) -> bool:
	var effects_equal = 0
	for effect_a in item_a.effects:
		for effect_b in item_b.effects:
			if effect_a == effect_b:
				effects_equal += 1
				break
	
	if effects_equal != item_a.effects.size() or effects_equal != item_b.effects.size():
		return false
		print("fasle")
	return true
