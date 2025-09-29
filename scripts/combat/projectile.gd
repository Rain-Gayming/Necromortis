class_name Projectile
extends CharacterBody2D 

@export var sprite: Sprite2D
@export var player_spawned: bool
@export var entity_manager: EntityManager

@export_group("Stats")
@export var stats: ProjectileResource
@export var bonus_damage: float
@export var bonus_speed: float

@export_group("Movement")
@export var direction: Vector2

@export_group("Homing")
@export var target: Node2D
@export var had_target: bool

func _ready():
	look_at(to_global(direction))
	if stats.is_homing:
		if player_spawned:
			if target == null:
				target = get_closest_target()
			if target != null:
				had_target = true

func _process(_delta: float) -> void:
	velocity = direction * stats.speed 
	
	# move towards a target if it has one
	if stats.is_homing and target != null:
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
		var damage = randi_range(stats.min_damage, stats.max_damage)	
		area.take_damage(damage)
		queue_free()

func get_closest_target() -> Node2D:
	var closest_entity: Node2D
	for entity in get_tree().get_nodes_in_group("entity"):
		if entity.entity_manager.is_dead:
			continue

		if closest_entity == null:
			closest_entity = entity
			continue

		if entity.position.distance_to(get_global_mouse_position()) < closest_entity.position.distance_to(get_global_mouse_position()) :
			closest_entity = entity

	return closest_entity

func _on_area_body_entered(body:Node2D) -> void:
	if body is TileMapLayer:	
		queue_free()
