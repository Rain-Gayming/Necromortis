class_name AttackState
extends State

@export var sprite: AnimatedSprite2D
@export var state_machine: StateMachine
@export var hit_box: Node2D

func run() -> void:
	sprite.play("attack_spear")


func _on_sprite_animation_finished() -> void:
	if sprite.animation == "attack_spear":
		hit_box.process_mode = Node.PROCESS_MODE_DISABLED
		state_machine.swap_state(IdleState)	


func _on_sprite_frame_changed() -> void:
	if sprite.frame == 6 or sprite.frame == 7:
		hit_box.process_mode = Node.PROCESS_MODE_ALWAYS
	else:
		hit_box.process_mode = Node.PROCESS_MODE_DISABLED

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area is not HitBox:
		return

	if area.entity_manager.entity and area.entity_manager.entity.is_in_group("entity"):
		return

	area.entity_manager.stat_manager.change_health(-15)
