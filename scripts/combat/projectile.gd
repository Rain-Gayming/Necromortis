class_name Projectile
extends Node

@export_group("Stats")
@export var direction: Vector2
@export var speed: float

@export_group("Homing")
@export var is_homing: bool
@export var target: Node2D
