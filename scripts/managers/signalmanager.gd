extends Node

signal player_add_item(item)
func emit_player_add_item(item: ContainerItem):
	player_add_item.emit(item)

signal interactable_cursor(should_lock)
func emit_interactable_cursor(should_lock: bool):
	interactable_cursor.emit(should_lock)

signal player_start_position(position)
func emit_player_start_position(position):
	print(position)
	player_start_position.emit(position)

signal play_game()
func emit_play_game():
	play_game.emit()

signal exit_game()
func emit_exit_game():
	exit_game.emit()

signal open_upgrade_ui(upgrade)
func emit_open_upgrade_ui(upgrade: Upgrade):
	open_upgrade_ui.emit(upgrade)

signal toggle_pause()
func emit_toggle_pause():
	toggle_pause.emit()
