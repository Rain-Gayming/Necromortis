class_name EnemyManager
extends EntityManager 

@export var attack_range: float
@export var interactable_loot: Area2D 
@export var collider: Node2D
@export var target: Node2D
@export var agent: NavigationAgent2D
@export var sprite: AnimatedSprite2D
var current_move_speed: float
var has_flipped: bool

func _ready():
	current_move_speed = entity_stats.walk_speed

func _process(_delta: float) -> void:
	collider.disabled = stat_manager.is_dead
	
	if target != null:
		state_machine.swap_state(MovementState)

		var dir = to_local(agent.get_next_path_position()).normalized()
		agent.target_position = target.global_position

		var distance_to_target = position.distance_to(agent.target_position) 

		if distance_to_target < agent.target_desired_distance:
			state_machine.swap_state(IdleState)
			
			return
		
		if dir.x < 0:
			has_flipped = true
			sprite.position = Vector2()
			sprite.position = Vector2(-7, -14)
		elif dir.x > 0:
			has_flipped = false
			sprite.position = Vector2(7, -14)
		sprite.flip_h = has_flipped

		state_machine.current_state.move(dir, current_move_speed)
	else:
		state_machine.swap_state(PatrolState)
func make_path() -> void:
	if target == null:
		return

	if stat_manager.is_dead:
		return

	agent.target_position = target.global_position

func _on_agent_timer_timeout() -> void:
	make_path()
