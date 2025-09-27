class_name CastingState
extends AttackState 

@export var cast_timer: Timer
@export var has_run: bool
@export var spawn_point: Node2D
@export var projectile_to_spawn: PackedScene
@export var current_spell: Spell

func run() -> void:
	super()
	if not has_run:
		has_run = true
		cast_timer.start()

func _on_cast_timer_timeout() -> void:
	has_run = false 
	var spawned_projectile: SpellProjectile 
	spawned_projectile = projectile_to_spawn.instantiate()
	spawned_projectile.spell = current_spell


	current_spell.calculate_mana_cost()
	var attack_direction = Vector2(0,0)
	# gets the projectiles direction based off the spawn point and the mouses position
	spawned_projectile.direction = attack_direction 
	spawned_projectile.target =  entity_manager.target 
	# sets the projectiles position to the spawn point
	spawned_projectile.global_position = spawn_point.global_position

	# renders the projectile
	get_tree().current_scene.add_child(spawned_projectile)
