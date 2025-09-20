class_name EnemyManager
extends EntityManager 

@export var attack_range: float
@export var interactable_loot: Area2D 
@export var collider: Node2D
@export var agent: NavigationAgent2D
@export var sprite: AnimatedSprite2D
@export var target: Node2D

var current_move_speed: float

func _ready():
	current_move_speed = entity_stats.walk_speed

func _process(_delta: float) -> void:
	collider.disabled = stat_manager.is_dead
	
func make_path() -> void:
	if target == null:
		return

	if stat_manager.is_dead:
		return

	agent.target_position = target.global_position

func _on_agent_timer_timeout() -> void:
	make_path()
