class_name Spawner
extends Node2D

@export var debug_sprite: Sprite2D
@export var enemy_to_spawn: PackedScene
@export var room: Room
@export var enemy: Node2D
@export var has_spawned := false

func _ready() -> void:
	debug_sprite.visible = false

func _process(delta):
	if not has_spawned:
		return

	if enemy == null:
		room.enemies_left -= 1

func spawn_enemy():
	var new_enemy = enemy_to_spawn.instantiate()
		
	new_enemy.global_position = global_position
	
	room.enemies_left += 1
	enemy = new_enemy
	has_spawned = true
	get_tree().current_scene.add_child(new_enemy)
