class_name RandomGenerator
extends Node

@export_group("Assets")
@export var rooms: Array[PackedScene]

@export_group("Constraints")
@export var dimensions: Vector2i = Vector2i(7,5)
@export var start: Vector2i = Vector2i(3, 0)
@export var critical_path_length: int = 13
@export var branch_length: Vector2i = Vector2i(1,4)
@export var branches: int = 3

@export_group("Tracking Debug")
@export var dungeon: Array
@export var branch_canidates: Array[Vector2i]


func _ready() -> void:
	initialize_dungeon()
	
	place_entrance()
	generate_path(start, critical_path_length, "C")
	generate_branches()
	render_paths()

	print_dungeon()

func initialize_dungeon():
	for x in dimensions.x:
		dungeon.append([])
		for y in dimensions.y:
			dungeon[x].append(0)

func place_entrance():
	start.x = randi_range(0, dimensions.x - 1)
	start.y = randi_range(0, dimensions.y - 1)

	dungeon[start.x][start.y] = "S"

func generate_path(from: Vector2i, length: int, marker: String) -> bool:
	if length == 0: return true

	var current: Vector2i = from 
	var direction: Vector2i

	match randi_range(0, 3):
		0: direction = Vector2i.UP
		1: direction = Vector2i.RIGHT
		2: direction = Vector2i.DOWN
		3: direction = Vector2i.LEFT
	
	for i in 4:	
		if (current.x + direction.x >= 0 and current.x + direction.x < dimensions.x 
			and current.y + direction.y>= 0 and current.y + direction.y < dimensions.y
			and not dungeon[current.x + direction.x][current.y + direction.y]):
				current += direction
				dungeon[current.x][current.y] = marker 
				
				if length > 1:
					branch_canidates.append(current)

				if generate_path(current, length - 1, "C"):

					return true	
				else:
					branch_canidates.erase(current)
					dungeon[current.x][current.y] = i
					current -= direction
		direction = Vector2(direction.y, -direction.x)
	return false

func generate_branches():
	var branches_created = 0
	var canidate: Vector2i

	while branches_created < branches and branch_canidates.size():
		canidate = branch_canidates[randi_range(0, branch_canidates.size() - 1)]
		if generate_path(canidate, randi_range(branch_length.x, branch_length.y ), str(branches_created +1)):
			branches_created += 1
		else:
			branch_canidates.erase(canidate)


func render_paths():
	for x in dimensions.x:
		for y in dimensions.y:
			if dungeon[x][y]:
				var new_room: Node2D
				new_room = rooms[0].instantiate()
				get_tree().current_scene.add_child(new_room)


func print_dungeon():
	var dungeon_as_string = ""
	for y in range(dimensions.y -1, -1, -1):
		for x in dimensions.x:
			if dungeon[x][y]:
				dungeon_as_string += "[" + str(dungeon[x][y]) + "]"
			else:
				dungeon_as_string += "    "
		dungeon_as_string += '\n'
	print(dungeon_as_string)
