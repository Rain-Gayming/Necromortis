class_name SpellProjectile
extends Projectile


@export_group("Stats")
@export var spell: Spell

var should_destroy

func _ready():
	look_at(to_global(direction))
	
	sprite.texture = spell.spell_icon

	if spell.is_homing:
		if player_spawned:
			target = get_closest_target()
			if target != null:
				had_target = true



func _process(_delta: float) -> void:
	velocity = direction * (spell.speed + bonus_speed)
	
	# move towards a target if it has one
	if spell.is_homing and target != null:
		direction = position.direction_to(target.position) 
		look_at(to_global(direction))

	# if the projectiles lost its target (eg it died) look for a new one, if it cant find one move in the direction
	if had_target and target == null:
		if get_closest_target() == null:
			had_target = false
		else:
			target = get_closest_target()
		

	move_and_slide()


func _on_area_area_entered(area:Area2D) -> void:
	
	var first_hit_enemy: EntityManager
	
	# adds the entity it hit
	if player_spawned:
		if area is HitBox and not area.is_in_group("player"):
			first_hit_enemy = area.entity_manager
		else:
			projectile_despawn(area)
			return
	else:
		if area is HitBox and area.is_in_group("player"):
			first_hit_enemy = area.entity_manager
		else:
			projectile_despawn(area)
			return
	if first_hit_enemy:
		trigger_effects(first_hit_enemy, true, entity_manager)

	# for each entity in the world
	for entity in get_tree().get_nodes_in_group("entity"):
		if entity.is_in_group("player") and player_spawned:
			return

		trigger_effects(entity.entity_manager, false, entity_manager)
		if should_destroy:
			queue_free()
	
	if area is HitBox:
		if area.entity_manager.stat_manager.is_dead:
			return

		despawn(area)

func projectile_despawn(area: Area2D) -> void:
	if area.is_in_group("projectile"):
		if area.get_parent().player_spawned and player_spawned:
			return
		if not area.get_parent().player_spawned and not player_spawned:
			return
		area.get_parent().queue_free()

func trigger_effects(target_entity: EntityManager, ignore_range: bool, from_entity_manager: EntityManager):
	for effect in spell.effects:
		var distance = global_position.distance_to(target_entity.global_position)

		# if its out of the range go to the next entity
		if not ignore_range:
			if distance < (effect.effect_range + from_entity_manager.spell_range_buff):
				effect.trigger(target_entity, from_entity_manager)
		else:
			effect.trigger(target_entity, from_entity_manager)

		if target_entity.stat_manager.is_dead:
			if effect.triggers_on_dead:
				should_destroy = true	
			

func _on_despawn_timer_timeout() -> void:
	queue_free()

func despawn(area: Area2D):
	if player_spawned:	
		if not area.is_in_group("player") and not area.is_in_group("projectile"):	
			queue_free()
	else:
		if area.is_in_group("player") and not area.is_in_group("projectile"):	
			queue_free()
