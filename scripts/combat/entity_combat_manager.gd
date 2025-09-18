class_name EntityCombatManager
extends CombatManager 

@export var is_in_combat: bool
@export var is_hostile: bool
@export var entity: Entity

# @export var sprite: AnimatedSprite2D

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
