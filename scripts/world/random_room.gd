class_name RandomRoom
extends Resource 

@export var level: PackedScene



@export_group("exits")
@export var exits: Array[int]
# 0: north, 1: south, 2: east, 3: west
@export_group("exit positions")
@export var north_position: Vector2
@export var south_position: Vector2
@export var east_position: Vector2
@export var west_position: Vector2
