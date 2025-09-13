class_name HitBox
extends Area2D 

@export var entity_manager: EntityManager

func take_damage(damage: int):
	entity_manager.take_damage(damage)	
