extends Node

@export var main_menu_scene: PackedScene
@export var pause_menu: Control

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("game_pause"):
		pause_menu.visible = !pause_menu.visible
		SignalManager.emit_toggle_pause()



func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/scene_ui_main_menu.tscn")
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE	
	SignalManager.emit_toggle_pause()

func _on_resume_button_pressed() -> void:
	SignalManager.emit_toggle_pause()
	pause_menu.visible = false
