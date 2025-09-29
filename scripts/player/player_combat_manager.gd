class_name PlayerCombatManager
extends CombatManager 

@export var player_movement: PlayerMovement  
@export var attack_point: Node2D
@export var player_weapon_holder: Node2D
@export var stat_manager: StatManager

@export_group("Spell Specific")
@export var current_spell: Spell
@export var spell_projectile_scene: PackedScene
@export var projectile_scene: PackedScene
@export var summon_limit: int
@export var current_summons: int

func _process(_delta: float) -> void:
	player_weapon_holder.rotation = (get_global_mouse_position() - global_position).normalized().angle()	
	if Input.is_action_just_pressed("input_left_mouse"):
		attack()

func attack() -> void:
	super();
	
	var attack_direction = attack_point.global_position.direction_to(get_global_mouse_position())
	if attack_direction.x < 0:
		player_movement.has_flipped = true
	else:
		player_movement.has_flipped = false 

	# spawns a new projectile
	if current_spell:
		var mana_cost = current_spell.calculate_mana_cost()
		if stat_manager.current_mana >= mana_cost:
			var spawned_projectile: Projectile 
			spawned_projectile = spell_projectile_scene.instantiate()
			spawned_projectile.spell = current_spell
			
			stat_manager.current_mana -= (mana_cost - entity_manager.spell_cost_buff) 
			print(mana_cost)
			# gets the projectiles direction based off the spawn point and the mouses position
			spawned_projectile.direction = attack_direction 
			spawned_projectile.player_spawned = true
			# sets the projectiles position to the spawn point
			spawned_projectile.global_position = attack_point.global_position

			spawned_projectile.bonus_damage = entity_manager.spell_dmg_buff
			spawned_projectile.bonus_speed = entity_manager.spell_speed_buff
			
			spawned_projectile.entity_manager = entity_manager
			# renders the projectile
			get_tree().current_scene.add_child(spawned_projectile)
