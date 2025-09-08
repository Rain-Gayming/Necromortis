extends Node

signal player_add_item(item)
func emit_player_add_item(item: ContainerItem):
	player_add_item.emit(item)
