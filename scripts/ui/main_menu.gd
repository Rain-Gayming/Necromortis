extends Node

@export var world_scene: PackedScene

func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(world_scene)
	SignalManager.emit_play_game()
