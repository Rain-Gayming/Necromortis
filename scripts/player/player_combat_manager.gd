class_name PlayerCombatManager
extends CombatManager 

@export_group("References")
@export var player_movement: PlayerMovement  
@export var attack_point: Node2D
@export var player_weapon_holder: Node2D
@export var stat_manager: StatManager
@export var sprite: AnimatedSprite2D

@export_group("Attack")
@export var is_attacking: bool
@export var can_magic_attack: bool

@export_group("Melee")
@export var melee_attack_box: CollisionShape2D 
@export var melee_attack_timer: Timer

@export_group("Spell Specific")
@export var magick_attack_timer: Timer
@export var current_spell: Spell
@export var spell_projectile_scene: PackedScene
@export var projectile_scene: PackedScene
@export var summon_limit: int
@export var current_summons: int

var is_attack_spell: bool
var is_attack_melee: bool

func _ready():
	can_magic_attack = true

func _process(_delta: float) -> void:
	player_weapon_holder.rotation = (get_global_mouse_position() - global_position).normalized().angle()	
	if Input.is_action_just_pressed("input_left_mouse"):
		is_attack_spell = true	
		attack()

	if Input.is_action_just_pressed("input_right_mouse"):
		is_attack_melee = true 
		attack()

	is_attack_melee = false
	is_attack_spell = false

func attack() -> void:
	super();
	var attack_direction = attack_point.global_position.direction_to(get_global_mouse_position())
	if attack_direction.x < 0:
		player_movement.has_flipped = true
	else:
		player_movement.has_flipped = false 

	if is_attack_spell and can_magic_attack:
		# spawns a new projectile
		if current_spell :
			var mana_cost = current_spell.calculate_mana_cost()
			#if stat_manager.current_mana >= mana_cost:
			var spawned_projectile: Projectile 
			spawned_projectile = spell_projectile_scene.instantiate()
			spawned_projectile.spell = current_spell
			
			stat_manager.current_mana -= (mana_cost - entity_manager.spell_cost_buff) 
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

			can_magic_attack = false
			magick_attack_timer.start()

	if is_attack_melee and not is_attacking:
		is_attacking = true	
		melee_attack_box.set_deferred("disabled", false)
		melee_attack_timer.start()
		sprite.play("melee_attack")


func _on_attack_box_area_entered(area: Area2D) -> void:
	if area is not HitBox:
		return

	if not area.entity_manager.entity.is_in_group("entity"):
		return
	if area.is_in_group("projectile"):
		return

	area.entity_manager.stat_manager.change_health(-15)


func _on_melee_attack_timer_timeout() -> void:
	melee_attack_box.set_deferred("disabled", true)
	is_attacking = false

func _on_magic_attack_timer_timeout() -> void:
	can_magic_attack = true 
