class_name MeleeState
extends AttackState


@export var hit_box: Node2D

func _on_sprite_animation_finished() -> void:
	super()
	if entity_sprite.animation == "attack":
		hit_box.process_mode = Node.PROCESS_MODE_DISABLED
	

func _on_sprite_frame_changed() -> void:
	if entity_sprite.frame == 6 or entity_sprite.frame == 7:
		hit_box.process_mode = Node.PROCESS_MODE_ALWAYS
	else:
		hit_box.process_mode = Node.PROCESS_MODE_DISABLED

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area is not HitBox:
		return

	if area.entity_manager.entity and area.entity_manager.entity.is_in_group("entity"):
		return

	area.entity_manager.stat_manager.change_health(-entity_manager.entity_stats.melee_damage)
