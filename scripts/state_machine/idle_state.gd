class_name IdleState
extends State

@export var sprite: AnimatedSprite2D
@export var combat_manager: CombatManager
@export var state_machine: StateMachine
@export var entity_manager: EntityManager

func run():
	sprite.play("idle")

	combat_manager.detect_hostile_targets()
	state_machine.swap_state(FollowState)
