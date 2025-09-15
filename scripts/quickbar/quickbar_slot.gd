class_name QuickBarSlot
extends Node

@export var player_manager: PlayerManager
@export var slottable: QuickSlotable

func clicked():
	slottable.quickslot_used(player_manager)	
