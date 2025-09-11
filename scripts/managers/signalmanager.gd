extends Node

signal player_add_item(item)
func emit_player_add_item(item: ContainerItem):
	player_add_item.emit(item)

signal scale_cursor(size, position, should_lock)
func emit_scale_cursor(size: Vector2, position: Vector2, should_lock: bool):
	scale_cursor.emit(size, position, should_lock)
