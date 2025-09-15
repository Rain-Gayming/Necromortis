extends Interactable

@export var parent: Node2D
@export var item: ContainerItem

func _ready() -> void:
	if item.amount == 0:
		item.amount = 1

func interact():
	super()
	
	SignalManager.emit_player_add_item(item.duplicate())

	if parent:
		parent.queue_free()

	queue_free()
