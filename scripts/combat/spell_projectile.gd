class_name SpellProjectile
extends Projectile


@export_group("Stats")
@export var spell: Spell

func _ready():
	look_at(to_global(direction))
	
	sprite.texture = spell.spell_icon

	if spell.is_homing:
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
	if area is HitBox:
		for effect in spell.effects:
				
			var entities_in_range: Array[EntityManager]
			
			# add the entity hit to the array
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
				if not area.entity_manager.is_dead:
					
					# this needs some way of changing the effect for each one
					# possibly a function in the effect
					var change = randi_range(effect.min_magnitude, effect.max_magnitude)
					entity.change_health(change)
					
				else:
					if effect is ReviveEffect:
						
						# revives the entity and turns them to the player if needed
						area.entity_manager.revive()
						area.entity_manager.combat_manager.is_hostile = !effect.turns_target

		
		queue_free()
