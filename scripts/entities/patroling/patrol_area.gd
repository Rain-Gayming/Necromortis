class_name PatrolArea
extends Node2D

@export var entities_patroling: Array[Entity]
@export var patrol_points: Array[Node2D]

func _ready():
	connect("get_patrol_position", get_random_point_signal)

	for child in get_children():
		if child is PatrolPoint:
			patrol_points.append(child)

func _process(_delta: float) -> void:
	for entity in entities_patroling:
		if entity.entity_manager.target:
			return

		entity.entity_manager.target = get_random_point()

func get_random_point_signal(entity: EntityManager):
	print("wa")	
	if not entities_patroling.has(entity.get_parent()):
		print("entity" + entity.get_parent().name + " does not exist in my list")	
		return

	entity.target = get_random_point()

func get_random_point() -> Node2D:
	
	var rand = randi_range(0, patrol_points.size() - 1)
	var random_point =	patrol_points[rand] 

	if random_point.is_focused:
		get_random_point()
	print(random_point)	
	return random_point
