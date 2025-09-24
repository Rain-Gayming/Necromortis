class_name FollowState
extends State

@export var target: Node2D
@export var agent: NavigationAgent2D
@export var character_body: CharacterBody2D
@export var sprite: AnimatedSprite2D
@export var entity_manager: EntityManager

var has_flipped: bool

func run() -> void:
	
	target = entity_manager.target
	
	if not target:
		print(character_body.name + " has no target")
		return

	sprite.play("walking")		
	
	var distance_to_target = global_position.distance_to(target.global_position) 
	if target.is_in_group("player"):
		if distance_to_target < entity_manager.entity_stats.attack_range:
			get_parent().swap_state(AttackState)
			return
		if distance_to_target > entity_manager.entity_stats.follow_distance:
			get_parent().swap_state(PatrolState)
			return

	if distance_to_target < agent.target_desired_distance:
		print(character_body.name + " has reached its target")
		get_parent().swap_state(PatrolState)
		return

	move(entity_manager.entity_stats.walk_speed)
	

func move(speed: float):
	
	# set the target position
	agent.target_position = target.global_position
	
	# get the direction to the next path position
	var dir = character_body.global_position.direction_to(agent.get_next_path_position()) 

	# flip the sprite if moving left	
	if dir.x < 0:
		has_flipped = true
		sprite.position = Vector2(-7, -14)
		sprite.flip_h = has_flipped
	elif dir.x > 0:
		has_flipped = false
		sprite.position = Vector2(7, -14)
		sprite.flip_h = has_flipped

	# calculate the velocity
	var velocity = dir * speed
	
	# apply the velocity and move the entity
	character_body.velocity = velocity
	character_body.move_and_slide()
