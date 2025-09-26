class_name Spawner
extends Node2D

@export var debug_sprite: Sprite2D
@export var enemy_to_spawn: PackedScene
@export var room: Room
@export var enemy: Node2D
@export var has_spawned := false
@export var has_counted_enemy_death := false
func _ready() -> void:
	debug_sprite.visible = false

func _process(delta):
	if not has_spawned:
		return

	if not enemy:
		if has_counted_enemy_death:
			return
		room.enemies_left -= 1
		has_counted_enemy_death = true

func spawn_enemy():
	var new_enemy = enemy_to_spawn.instantiate()
		
	new_enemy.global_position = global_position
	new_enemy.entity_manager.spawned_from = self	
	room.enemies_left += 1
	enemy = new_enemy
	get_tree().current_scene.add_child(new_enemy)
	
	has_spawned = true
