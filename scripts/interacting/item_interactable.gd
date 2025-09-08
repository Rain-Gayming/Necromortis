extends Interactable

@export var item: ContainerItem

func interact():
	super()
	SignalManager.emit_player_add_item(item)
