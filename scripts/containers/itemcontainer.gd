class_name ItemContainer
extends Node

@export var items_in_container: Array[ContainerItem]
@export var max_items: int = 30

func add_item(item_to_add: ContainerItem) -> bool:
	# if the amount of items in the container is equal to the max stop adding the item
	if items_in_container.size() >= max_items:
		print("inventory at full capacity")
		return false 
	
	# if it cant stack add it to a new slot
	if not item_to_add.item.can_stack:
		add_new_item(item_to_add)
		return true
	
	# if the inventory has the item add it to the amount
	for item in items_in_container:
		if item.item == item_to_add.item:
			add_existing_item(item, item_to_add)
			return true

	# if all else fails add a new slot
	add_new_item(item_to_add)
	return true

func add_new_item(item_to_add: ContainerItem):
	print("adding new")	
	items_in_container.append(item_to_add)

func add_existing_item(to_add_to:ContainerItem, item_to_add: ContainerItem):
	to_add_to.amount += item_to_add.amount	
