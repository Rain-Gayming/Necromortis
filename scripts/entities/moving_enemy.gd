extends Entity 

func _on_agent_timer_timeout() -> void:
	entity_manager.make_path()


func _on_hitbox_area_entered(area: Area2D) -> void:
	pass # Replace with function body.

