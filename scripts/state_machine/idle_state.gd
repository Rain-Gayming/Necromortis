class_name IdleState
extends State

@export var sprite: AnimatedSprite2D

func run():
	sprite.play("idle")
