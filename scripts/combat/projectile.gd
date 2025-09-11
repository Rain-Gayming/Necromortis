class_name Projectile
extends CharacterBody2D 

@export_group("Stats")
@export var direction: Vector2
@export var speed: float

@export_group("Homing")
@export var is_homing: bool
@export var target: Node2D

func _ready():
	look_at(direction)

func _process(delta: float) -> void:
	velocity = direction * speed	
	
	if is_homing:
		direction = position.direction_to(target.position) 
		look_at(target.position)

	move_and_slide()
