class_name CastingState
extends AttackState 

@export var has_run: bool
@export var puff_effect: AnimatedSprite2D

@export_group("Casting")
@export var can_cast: bool = true
@export var cast_timer: Timer
@export var cast_delay_timer: Timer

@export_group("Spell Info")
@export var spawn_point: Node2D
@export var projectile_to_spawn: PackedScene
@export var current_spell: Spell

func run() -> void:
	super()
	if not has_run:
		has_run = true
		cast_timer.start()

func _on_cast_timer_timeout() -> void:
	if not can_cast:
		return
	if entity_manager.stat_manager.is_dead:
		return
	
	has_run = false

	# play puff effect
	puff_effect.visible = true
	puff_effect.play("puff")

	# spawn projectile
	var spawned_projectile: SpellProjectile 
	spawned_projectile = projectile_to_spawn.instantiate()
	
	# set spell info
	spawned_projectile.spell = current_spell
	spawned_projectile.target =  entity_manager.target 
	spawned_projectile.entity_manager = entity_manager

	current_spell.calculate_mana_cost()
	var attack_direction = entity_manager.global_position.direction_to(entity_manager.target.global_position) 
	
	# gets the projectiles direction based off the spawn point and the mouses position
	spawned_projectile.direction = attack_direction 

	# sets the projectiles position to the spawn point
	spawned_projectile.global_position = spawn_point.global_position

	# renders the projectile
	get_tree().current_scene.add_child(spawned_projectile)
	
	cast_delay_timer.start()
	can_cast = false
	cast_timer.stop()

func _on_puff_animation_finished() -> void:
	puff_effect.visible = false


func _on_cast_wait_timeout() -> void:
	can_cast = true
