class_name DungeonDoor
extends Node2D

@export var has_been_triggered: bool
@export var room: Room
@export var door_collider: CollisionShape2D
@export var sprite: AnimatedSprite2D

func _on_area_2d_area_entered(area: Area2D) -> void:
	if not area.is_in_group("player"):
		return

	if has_been_triggered:
		return
	
	room.start_room()

func close():
	door_collider.set_deferred("disabled", false)
	has_been_triggered = true
	sprite.play("open")

func open():
	door_collider.set_deferred("disabled", true)
	sprite.play("close")
