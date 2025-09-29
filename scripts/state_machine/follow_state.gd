class_name FollowState
extends State

@export var target: Node2D
@export var agent: NavigationAgent2D
@export var character_body: CharacterBody2D
@export var sprite: AnimatedSprite2D
@export var entity_manager: EntityManager
@export var to_flip: Node2D
@export var raycast: RayCast2D

func run() -> void:
	
	target = entity_manager.target
	
	if not target:
		entity_manager.state_machine.swap_state(IdleState)	
		return

	sprite.play("walking")		
	
	var distance_to_target = global_position.distance_to(target.global_position) 
	if target.is_in_group("player"):
		if distance_to_target <= entity_manager.entity_stats.attack_range:
			raycast.target_position = target.global_position
			

			match entity_manager.entity_stats.attack_type:
				EnumManager.AttackType.Melee:
					get_parent().swap_state(MeleeState)
				EnumManager.AttackType.Casting:
					get_parent().swap_state(CastingState)
			return
		elif distance_to_target > entity_manager.entity_stats.follow_distance:
			get_parent().swap_state(PatrolState)
			return
	elif distance_to_target < agent.target_desired_distance:
		# print(character_body.name + " has reached its target")
		get_parent().swap_state(PatrolState)
		return

	move(entity_manager.entity_stats.walk_speed)
	

func move(speed: float):
	
	# set the target position
	agent.target_position = target.global_position
	
	# get the direction to the next path position
	var dir = character_body.global_position.direction_to(agent.get_next_path_position()) 
	# calculate the velocity
	var velocity = dir * speed
	
	# flip the object if moving right 
	if dir.x < 0:
		to_flip.scale.x = 1
	elif dir.x > 0:
		to_flip.scale.x = -1


	# apply the velocity and move the entity
	character_body.velocity = velocity
	character_body.move_and_slide()
