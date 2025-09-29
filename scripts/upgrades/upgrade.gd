@tool
class_name Upgrade
extends Resource 

@export var upgrade_name: String
@export_multiline var base_upgrade_description: String
@export_multiline var upgrade_description: String
@export var upgrade_icon: Texture2D

func trigger(player_manager: PlayerManager):
	pass

@export_tool_button("Set Description", "Callable") var a = get_description
func get_description() -> String:
	return ""
