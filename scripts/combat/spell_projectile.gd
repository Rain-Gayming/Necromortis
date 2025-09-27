class_name SpellProjectile
extends Projectile


@export_group("Stats")
@export var spell: Spell

func _ready():
	look_at(to_global(direction))
	
	sprite.texture = spell.spell_icon

	if spell.is_homing:
		if player_spawned:
			target = get_closest_target()
			if target != null:
				had_target = true



func _process(_delta: float) -> void:
	velocity = direction * spell.speed 
	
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
	for effect in spell.effects:
			
		var entities_in_range: Array[EntityManager]
		entities_in_range.clear()
		
		if player_spawned:
			if area is HitBox and not area.is_in_group("player"):
				entities_in_range.append(area.entity_manager)
		else:
			if area is HitBox and area.is_in_group("player"):
				entities_in_range.append(area.entity_manager)

		# for each entity in the world
		for entity in get_tree().get_nodes_in_group("entity"):
			var distance = global_position.distance_to(entity.global_position)
		
			# if its out of the range go to the next entity
			if distance > effect.effect_range:
				continue
			
			# if its already counted skip it
			if entities_in_range.has(entity):
				continue


			# add it to the array
			entities_in_range.append(entity.entity_manager)

		# loop through the entities in the range
		for entity in entities_in_range:
			# if the entity isnt dead do non dead effects
			if not entity.stat_manager.is_dead:
				
				# this needs some way of changing the effect for each one
				# possibly a function in the effect
				var min_magnitude = -effect.min_magnitude if effect.min_neg else effect.min_magnitude
				var max_magnitude = -effect.max_magnitude if effect.max_neg else effect.max_magnitude

				var change = round(randf_range(min_magnitude, max_magnitude))
				entity.stat_manager.change_health(change)
				
				despawn(area)	
			else:
				if effect is ReviveEffect:
					# revives the entity and turns them to the player if needed
					entity.stat_manager.revive()
				
					entity.combat_manager.is_hostile = !effect.turns_target
					
					despawn(area)	
		entities_in_range.clear()

func _on_despawn_timer_timeout() -> void:
	queue_free()

func despawn(area: Area2D):
	if player_spawned:	
		if not area.is_in_group("player") and not area.is_in_group("projectile"):	
			queue_free()
	else:
		if area.is_in_group("player") and not area.is_in_group("projectile"):	
			queue_free()
