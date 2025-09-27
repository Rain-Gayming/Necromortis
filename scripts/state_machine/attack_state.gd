class_name AttackState
extends State

@export var entity_sprite: AnimatedSprite2D
@export var weapon_sprite: AnimatedSprite2D
@export var state_machine: StateMachine
@export var entity_manager: EntityManager
func run() -> void:
	weapon_sprite.visible = true	
	entity_sprite.play("attack")
	weapon_sprite.play("attack")


func _on_sprite_animation_finished() -> void:
	if entity_sprite.animation == "attack":
		weapon_sprite.visible = false 
		state_machine.swap_state(IdleState)	


