class_name Room
extends Node2D

@export var doors: Array[DungeonDoor]
@export var spawners: Array[Spawner]
@export var shrouds: Array[Node2D]
@export var remove_shroud: bool
@export var enemies_left: int
@export var has_started := false
@export var has_cleared := false

func _ready() -> void:
	for child in get_children():
		if child.name == "doors":
			for door in child.get_children():
				door.room = self
				doors.append(door)

		if child.name == "spawners":
			for spawner in child.get_children():
				spawners.append(spawner)
				spawner.room = self

		if child.name == "shrouds":
			child.visible = true
			for shroud in child.get_children():
				shrouds.append(shroud)
func _process(delta):
	if not has_started:
		return

	if remove_shroud:
		for shroud in shrouds:
			shroud.modulate.a = lerpf(shroud.modulate.a, 0, 8.5 * delta)
	
	if enemies_left <= 0:
		if has_cleared:
			return

		for door in doors:
			door.open()
		
		has_cleared = true

func start_room():
	remove_shroud = true

	for door in doors:
		door.close()
		door.has_been_triggered = true

	for spawner in spawners:
		spawner.spawn_enemy()
	
	has_started = true
