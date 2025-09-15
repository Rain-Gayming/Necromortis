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
		if not area.entity_manager.is_dead:

			for effect in spell.effects:

				var change = randi_range(effect.min_magnitude, effect.max_magnitude)	
				area.change_health(change)
				
			queue_free()
		else:
			for effect in spell.effects:
				if effect is ReviveEffect:
					
					# revives the entity and turns them to the player if needed
					area.entity_manager.revive()
					area.entity_manager.combat_manager.is_hostile = !effect.turns_target

					queue_free()
