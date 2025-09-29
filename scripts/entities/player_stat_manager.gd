class_name PlayerStatManager
extends StatManager

func die():
	super()
	print("i am dead")
	RandomGeneration.new_world()
	current_health = max_health
	get_parent().get_parent().player_start_update(RandomGeneration.start * (16 * 16))

	for entity in get_tree().current_scene.get_children():
		if entity.is_in_group("projectile"):
			entity.queue_free()
