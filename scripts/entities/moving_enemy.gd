extends Entity 

@export var speed: float = 30

@export var target: Node2D
@export var agent: NavigationAgent2D

func _ready() -> void:
	make_path()

func _physics_process(_delta: float) -> void:
	if not entity_manager.is_dead:
		var dir = to_local(agent.get_next_path_position()).normalized()
	
		# gets the distance to the target
		# if the distance is less than the desired target distance then stop moving
		var distance_to_target = position.distance_to(agent.target_position) 
		if distance_to_target < agent.target_desired_distance:
			velocity = Vector2.ZERO
		else:
			velocity = dir * speed

		move_and_slide()

func make_path() -> void:
	if not entity_manager.is_dead:
		agent.target_position = target.global_position

func _on_agent_timer_timeout() -> void:
	make_path()
