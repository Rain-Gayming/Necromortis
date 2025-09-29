class_name PlayerStatManager
extends StatManager

func die():
	super()
	print("i am dead")
	RandomGeneration.new_world()
	current_health = max_health
	current_mana = max_mana 
	get_parent().get_parent().player_start_update(RandomGeneration.start * (16 * 16))

	for entity in get_tree().current_scene.get_children():
		if entity.is_in_group("projectile"):
			entity.queue_free()


func _on_mana_regen_timer_timeout() -> void:
	current_mana += mana_regeneration
	current_mana = clampf(current_mana, 0, max_mana)


func _on_health_regen_timer_timeout() -> void:
	current_health += health_regeneration 
	current_health = clampf(current_health, 0, max_health)

