class_name PatrolArea
extends Node2D

@export var entities_patroling: Array[Entity]
@export var patrol_points: Array[Node2D]

func _ready():
	for child in get_children():
		if child is PatrolPoint:
			patrol_points.append(child)

func _process(_delta: float) -> void:
	for entity in entities_patroling:
		if entity.entity_manager.target:
			return

		entity.entity_manager.target = get_random_point()
	
func get_random_point() -> Node2D:
	
	var rand = randi_range(0, patrol_points.size() - 1)
	var random_point =	patrol_points[rand] 

	if random_point.is_focused:
		get_random_point()
	
	return random_point
