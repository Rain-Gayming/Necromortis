class_name Room
extends Node2D

@export var doors: Array[DungeonDoor]
@export var spawners: Array[Spawner]
@export var shrouds: Array[Node2D]
@export var exits: Array[TileMapLayer] #0: east, 1: west, 2: south, 3: north
@export var remove_shroud: bool
@export var enemies_left: int
@export var has_started := false
@export var has_cleared := false
@export var is_starting_room: bool
func _ready() -> void:

	for child in get_children():
		if child.name == "doors":
			if is_starting_room:
				child.queue_free()	
				return
		
			for door in child.get_children():
				door.room = self
				doors.append(door)
	
			for i in doors.size():
				if exits[i].visible == true:
					doors[i].queue_free()
		
		if child.name == "spawners":
			if is_starting_room:
				child.queue_free()	
				return
		
			for spawner in child.get_children():
				spawners.append(spawner)
				spawner.room = self
		
		if child.name == "shrouds":
			if is_starting_room:
				child.queue_free()	
				return
			child.visible = true
			for shroud in child.get_children():
				shrouds.append(shroud)
func _process(delta):
	if not has_started:
		return

	if is_starting_room:
		return

	if remove_shroud:
		for shroud in shrouds:
			shroud.modulate.a = lerpf(shroud.modulate.a, 0, 8.5 * delta)
	
	if enemies_left <= 0:
		if has_cleared:
			return

		for door in doors:
			if door == null:
				continue
			door.open()
		
		has_cleared = true

func start_room():
	if is_starting_room:
		return

	remove_shroud = true

	for door in doors:
		if door == null:
			continue

		door.close()
		door.has_been_triggered = true

	for spawner in spawners:
		if  randf_range(0, 1) > 0.55:
			spawner.spawn_enemy()
	
	has_started = true
