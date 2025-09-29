extends ProgressBar

@export var stat_manager: StatManager

func _process(delta):
	max_value = stat_manager.max_health
	value = stat_manager.current_health
