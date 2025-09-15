class_name SpellProjectile
extends Projectile

@export_group("Stats")
@export var spell: Spell

func _ready():
	look_at(to_global(direction))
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

			var damage = randi_range(effect.min_magnitude, effect.max_magnitude)	
			area.take_damage(damage)
		
		queue_free()	
