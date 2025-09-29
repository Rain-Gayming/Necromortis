extends ProgressBar

@export var stat_manager: StatManager
@export var is_health: bool
@export var is_mana: bool

func _process(delta):
	if is_health:
		max_value = stat_manager.max_health
		value = stat_manager.current_health
	if is_mana:
		max_value = stat_manager.max_mana
		value = stat_manager.current_mana
