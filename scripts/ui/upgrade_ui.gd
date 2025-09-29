class_name UpgradeUI
extends Control 

@export var title: Label
@export var upgrade_name: Label
@export var upgrade_description: Label
@export var timer: Timer

var is_opening: bool = false 
var has_started_timer: bool = false

func _ready() -> void:
	SignalManager.open_upgrade_ui.connect(open_upgrade_ui)

func open_upgrade_ui(upgrade: Upgrade):
	upgrade_name.text = upgrade.upgrade_name
	upgrade_description.text = upgrade.get_description()

	has_started_timer = false
	is_opening = true

	timer.start()

func _process(delta: float) -> void:
	if is_opening:
		modulate.a = lerpf(modulate.a, 255, 1.5 * delta)
		if not has_started_timer:
			timer.start()
			has_started_timer = true
	else:
		modulate.a = lerpf(modulate.a, 0, 1.5 * delta)


func _on_timer_timeout() -> void:
	is_opening = false
	has_started_timer = false 
