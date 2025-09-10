class_name PlayerContainer
extends ItemContainer

@export var test_item: ContainerItem

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("game_inventory"):
		container_ui.visible = !container_ui.visible

	if Input.is_action_just_pressed("quickslot_1"):
		SignalManager.emit_player_add_item(test_item)

func _ready() -> void:
	SignalManager.player_add_item.connect(add_item)
