class_name PlayerStatManager
extends StatManager

var regen_mult : float = 1.0
@export var out_of_combat_timer: Timer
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

func change_health(change: float) -> void:
	super(change)

	if change <= 0:
		regen_mult = 1.0
		out_of_combat_timer.start()
func _on_mana_regen_timer_timeout() -> void:
	current_mana += mana_regeneration * regen_mult
	current_mana = clampf(current_mana, 0, max_mana)


func _on_health_regen_timer_timeout() -> void:
	current_health += health_regeneration * regen_mult 
	current_health = clampf(current_health, 0, max_health)



func _on_out_of_combat_timer_timeout() -> void:
	regen_mult = 2.5
