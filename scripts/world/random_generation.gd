extends Node

@export_group("Assets")
@export var world_timer: Timer
@export var rooms: Array[PackedScene]
@export var upgrade_scene: PackedScene

@export_group("Constraints")
@export var dimensions: Vector2i = Vector2i(7,5)
@export var start: Vector2i = Vector2i(3, 0)
@export var critical_path_length: int = 13
@export var branch_length: Vector2i = Vector2i(1,4)
@export var branches: int = 3

@export_group("Tracking Debug")
@export var dungeon: Array
@export var branch_canidates: Array[Vector2i]
@export var spawned_rooms: Array[Node2D]

@export_group("Upgrade Spawning")
@export var mid_room_upgrades: Array[Upgrade]
@export var max_mid_room_upgrades: int = 1
@export var mid_room_upgrades_change: float = 0.05
@export var mid_room_upgrades_at: Array[Vector2i] 

func _ready() -> void:
	SignalManager.play_game.connect(start_world_timer)
	SignalManager.exit_game.connect(exit_world)

func exit_world():
	for room in spawned_rooms:
		room.queue_free()
	
	spawned_rooms.clear()
	dungeon.clear()
	branch_canidates.clear()
	

func start_world_timer():
	world_timer.start()

func _on_timer_timeout() -> void:
	new_world() 
	world_timer.stop()

func new_world():
	for room in spawned_rooms:
		if room:
			room.queue_free()
	
	spawned_rooms.clear()
	dungeon.clear()
	branch_canidates.clear()
	
	initialize_dungeon()
	
	place_entrance()
	generate_path(start, critical_path_length, 2)
	generate_branches()
	
	print_dungeon()

	render_paths()
	SignalManager.emit_player_start_position(start * (16 * 16))


func initialize_dungeon():
	for x in dimensions.x:
		dungeon.append([])
		for y in dimensions.y:
			dungeon[x].append(0)

func place_entrance():
	start.x = randi_range(0, dimensions.x - 1)
	start.y = randi_range(0, dimensions.y - 1)

	dungeon[start.x][start.y] = 1

func generate_path(from: Vector2i, length: int, marker: int) -> bool:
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

				if generate_path(current, length - 1, 1):
					if mid_room_upgrades_at.size() < max_mid_room_upgrades:
						if mid_room_upgrades_change >= randf_range(0, 1):
							max_mid_room_upgrades += 1	
							mid_room_upgrades_at.push_front(current)		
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
	var rand_branch_amount = randi_range(0, branches)
	while branches_created < rand_branch_amount and branch_canidates.size():
		canidate = branch_canidates[randi_range(0, branch_canidates.size() - 1)]
		if generate_path(canidate, randi_range(branch_length.x, branch_length.y ), (branches_created + 1)):
			branches_created += 1
		else:
			branch_canidates.erase(canidate)


func render_paths():
	for x in dimensions.x:
		for y in dimensions.y:
			if dungeon[x][y]:
				var new_room: Room 
				new_room = rooms[0].instantiate()
				if Vector2i(x,y) == start or mid_room_upgrades_at.has(Vector2i(x,y)):
					new_room.is_special_room = true
				
				for i in 4:
					match i:
						0:
							if x == 0 or dungeon[x - 1][y] == 0:
								new_room.exits[0].visible = true  	
								new_room.exits[0].collision_enabled = true  	
						1:
							if x + 1 == dimensions.x or dungeon[x + 1][y] == 0:
								new_room.exits[1].visible = true  	
								new_room.exits[1].collision_enabled = true  	
						2:
							if y + 1 == dimensions.y or dungeon[x][y + 1] == 0:
								new_room.exits[2].visible = true  	
								new_room.exits[2].collision_enabled = true  	
						3:
							if y == 0 or dungeon[x][y - 1] == 0:
								new_room.exits[3].visible = true  	
								new_room.exits[3].collision_enabled = true  	
				
				new_room.position = Vector2(x * (16 * 16),y * (16 * 16))	
				get_tree().current_scene.add_child(new_room)
				spawned_rooms.append(new_room)

	for upgrade in mid_room_upgrades_at:
		var new_upgrade = upgrade_scene.instantiate()
		
		var random_upgrade = mid_room_upgrades.pick_random()
		new_upgrade.upgrade = random_upgrade

		new_upgrade.position = (upgrade* (16 * 16))
		get_tree().current_scene.add_child(new_upgrade)

func print_dungeon():
	var dungeon_as_string = ""
	for y in range(dimensions.y -1, -1, -1):
		for x in dimensions.x:
			dungeon_as_string += "[" + str(dungeon[x][y]) + "]"
		
		dungeon_as_string += '\n'
	print(dungeon_as_string)
