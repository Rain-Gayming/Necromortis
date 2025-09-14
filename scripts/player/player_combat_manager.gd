class_name PlayerCombatManager
extends CombatManager 

@export var current_projectile: PackedScene
@export var projectile_spawn_point: Node2D
@export var player_weapon_holder: Node2D
func _process(_delta: float) -> void:
	player_weapon_holder.rotation = (get_global_mouse_position() - global_position).normalized().angle()	
	if Input.is_action_just_pressed("input_left_mouse"):
		attack()

func attack() -> void:
	super();

	# spawns a new projectile
	var spawned_projectile: Projectile = current_projectile.instantiate()

	# gets the projectiles direction based off the spawn point and the mouses position
	spawned_projectile.direction = projectile_spawn_point.global_position.direction_to(get_global_mouse_position()) 
	
	# sets the projectiles position to the spawn point
	spawned_projectile.global_position = projectile_spawn_point.global_position
	
	# renders the projectile
	get_tree().current_scene.add_child(spawned_projectile)


