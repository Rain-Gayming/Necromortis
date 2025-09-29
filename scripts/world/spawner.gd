class_name Spawner
extends Node2D

@export var debug_sprite: Sprite2D
@export var possible_enemies: Array[PackedScene]
@export var room: Room
@export var enemy: Node2D
@export var has_spawned := false
@export var has_counted_enemy_death := false

@export var puff_effect: AnimatedSprite2D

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
	var new_enemy = possible_enemies.pick_random().instantiate() 
		
	# play puff effect
	puff_effect.visible = true
	puff_effect.play("puff")
	
	new_enemy.global_position = global_position
	new_enemy.entity_manager.spawned_from = self	
	room.enemies_left += 1
	enemy = new_enemy
	get_tree().current_scene.add_child(new_enemy)
	
	has_spawned = true

func _on_puff_animation_finished() -> void:
	puff_effect.visible = false
