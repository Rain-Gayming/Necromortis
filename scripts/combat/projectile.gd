class_name Projectile
extends Node2D

@export_group("Stats")
@export var direction: Vector2
@export var speed: float

@export_group("Homing")
@export var is_homing: bool
@export var target: Node2D

func _ready():
	look_at(direction)

func _process(delta: float) -> void:
	if is_homing:
		look_at(target.position)
