class_name EntityCombatManager
extends CombatManager 

@export var is_in_combat: bool
@export var is_hostile: bool
@export var entity: Entity
@export var sprite: AnimatedSprite2D
# @export var sprite: AnimatedSprite2D

func _ready():
	detect_hostile_targets()

func attack():
	is_in_combat = true
	entity.sprite.play("attack_spear")

func stop_attacking():
	if not is_in_combat:
		return

	if not entity.sprite.animation.contains("attack"):
		return

	if entity.sprite.animation_finished:
		is_in_combat = false


func _on_search_timer_timeout() -> void:
	detect_hostile_targets()	

func detect_hostile_targets():
	if is_hostile:
		var player = get_tree().get_first_node_in_group("player")
		var distance = player.global_position.distance_to(global_position)

		# if the distance is less than the sight range target the player
		if distance > entity_manager.entity_stats.sight_range:
			entity_manager.target = player
