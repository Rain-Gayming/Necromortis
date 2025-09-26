class_name Spawner
extends Node2D

@export var debug_sprite: Sprite2D
@export var enemy_to_spawn: PackedScene


func _ready() -> void:
	debug_sprite.visible = false

func spawn_enemy():
	var new_enemy = enemy_to_spawn.instantiate()
	
	new_enemy.global_position = global_position

	get_tree().current_scene.add_child(new_enemy)
