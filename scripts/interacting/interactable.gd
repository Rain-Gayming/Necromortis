class_name Interactable
extends Area2D

@export var is_hovered: bool

func _process(delta: float) -> void:
	if not is_hovered:
		return

	if not Input.is_action_just_pressed("game_interact"):
		return
	
	interact()


func _on_mouse_exited() -> void:
	is_hovered = false
	SignalManager.emit_interactable_cursor(false)

func _on_mouse_entered() -> void:
	is_hovered = true
	SignalManager.emit_interactable_cursor(true)



func interact():
	pass
