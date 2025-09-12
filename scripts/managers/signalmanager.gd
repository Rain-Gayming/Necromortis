extends Node

signal player_add_item(item)
func emit_player_add_item(item: ContainerItem):
	player_add_item.emit(item)

signal interactable_cursor(should_lock)
func emit_interactable_cursor(should_lock: bool):
	interactable_cursor.emit(should_lock)
