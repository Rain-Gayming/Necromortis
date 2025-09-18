class_name MovementState
extends State 

@export var character_body: CharacterBody2D
@export var sprite: AnimatedSprite2D

func run():
	sprite.play("walking")

func move(target: Vector2, speed: float):
	var velocity = target * speed
	character_body.velocity = velocity
	character_body.move_and_slide()
