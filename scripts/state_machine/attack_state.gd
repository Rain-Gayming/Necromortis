class_name AttackState
extends State

@export var entity_sprite: AnimatedSprite2D
@export var weapon_sprite: AnimatedSprite2D
@export var state_machine: StateMachine
@export var hit_box: Node2D

func run() -> void:
	weapon_sprite.visible = true	
	entity_sprite.play("attack_thrust")
	weapon_sprite.play("attack_thrust")


func _on_sprite_animation_finished() -> void:
	if entity_sprite.animation == "attack_thrust":
		hit_box.process_mode = Node.PROCESS_MODE_DISABLED
		weapon_sprite.visible = false 
		state_machine.swap_state(IdleState)	


func _on_sprite_frame_changed() -> void:
	if entity_sprite.frame == 6 or entity_sprite.frame == 7:
		hit_box.process_mode = Node.PROCESS_MODE_ALWAYS
	else:
		hit_box.process_mode = Node.PROCESS_MODE_DISABLED

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area is not HitBox:
		return

	if area.entity_manager.entity and area.entity_manager.entity.is_in_group("entity"):
		return

	area.entity_manager.stat_manager.change_health(-15)
