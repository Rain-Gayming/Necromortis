extends Entity 

@export var is_moving: bool
@export var speed: float = 30


@export_group("References")
@export var sprite: AnimatedSprite2D
@export var target: Node2D
@export var agent: NavigationAgent2D

func _ready() -> void:
	make_path()

func _physics_process(_delta: float) -> void:
	if not entity_manager.is_dead:

		if entity_manager.combat_manager.is_in_combat:
			return

		var dir = to_local(agent.get_next_path_position()).normalized()


		# gets the distance to the target
		# if the distance is less than the desired target distance then stop moving
		var distance_to_target = position.distance_to(agent.target_position) 
		if distance_to_target < agent.target_desired_distance:
			velocity = Vector2.ZERO
			is_moving = false	
		else:
			velocity = dir * speed
			is_moving = true


		if is_moving:
			sprite.play("walking")
		else:
			sprite.play("idle")
	
		move_and_slide()

func make_path() -> void:
	if not entity_manager.is_dead:
		agent.target_position = target.global_position
	
func _on_agent_timer_timeout() -> void:
	make_path()


func _on_mouse_entered() -> void:
	pass # Replace with function body.

