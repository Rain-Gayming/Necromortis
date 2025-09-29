extends Node

@export var upgrade: Upgrade
@export var sprite: Sprite2D

func _ready() -> void:
	sprite.texture = upgrade.upgrade_icon


func _on_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		if area is HitBox:
			area.entity_manager.upgrades.append(upgrade)
			area.entity_manager.upgrades_changed()
			SignalManager.emit_open_upgrade_ui(upgrade)	
			queue_free()
