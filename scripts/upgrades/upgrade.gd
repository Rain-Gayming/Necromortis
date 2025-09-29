class_name Upgrade
extends Resource 

@export var upgrade_name: String
@export_multiline var upgrade_description: String
@export var upgrade_icon: Texture2D

func trigger(player_manager: PlayerManager):
	pass
func get_description() -> String:
	return ""
