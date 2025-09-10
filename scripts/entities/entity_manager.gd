class_name EntityManager
extends Node

@export_group("Stats")
@export_group("Stats/Health")
@export var max_health: float
@export var current_health: float
@export var health_regeneration: float

func _ready() -> void:
	current_health = max_health

func take_damage(damage: float) -> void:
	current_health -= damage
	if current_health <= 0:
		die()

func die():
	print("i am dead")
