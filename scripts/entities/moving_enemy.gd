extends Entity 

func _on_agent_timer_timeout() -> void:
	entity_manager.make_path()
