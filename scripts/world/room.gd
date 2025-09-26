class_name Room
extends Node2D

@export var doors: Array[DungeonDoor]
@export var spawners: Array[Spawner]
@export var shroud: Node2D
@export var remove_shroud: bool
func _ready() -> void:
	for child in get_children():
		if child.name == "doors":
			for door in child.get_children():
				door.room = self
				doors.append(door)

		if child.name == "spawners":
			for spawner in child.get_children():
				spawners.append(spawner)
func _process(delta):
	if remove_shroud:	
		shroud.modulate.a = lerpf(shroud.modulate.a, 0, 8.5 * delta)

func start_room():
	remove_shroud = true
	for door in doors:
		door.close()
	for spawner in spawners:
		spawner.spawn_enemy()
