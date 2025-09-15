class_name HitBox
extends Area2D 

@export var entity_manager: EntityManager

func change_health(damage: int):
	entity_manager.change_health(damage)	
