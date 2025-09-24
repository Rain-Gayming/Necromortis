class_name AttackState
extends State

@export var sprite: AnimatedSprite2D
@export var state_machine: StateMachine
func run() -> void:
	sprite.play("attack_spear")


func _on_sprite_animation_finished() -> void:
	if sprite.animation == "attack_spear":
		state_machine.swap_state(IdleState)	
