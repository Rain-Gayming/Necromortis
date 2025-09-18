class_name AttackState
extends State

@export var sprite: AnimatedSprite2D

func run() -> void:
	sprite.play("attack_spear")
