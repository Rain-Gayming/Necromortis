class_name EntityManager
extends Node2D

@export var hit_collider: Area2D 
@export var sprite: AnimatedSprite2D

@export_group("UI")
@export var damage_ui: PackedScene

@export_group("Combat")
@export var combat_manager: EntityCombatManager

@export_group("Stats")
@export_group("Stats/Health")
@export var is_dead: bool # actual is dead flag
@export var is_dying: bool # animation trigger
@export var max_health: float
@export var current_health: float
@export var health_regeneration: float

func _ready() -> void:
	current_health = max_health

func damage_main_stat(main_stat: EnumManager.MainStat, damage: int):
	match main_stat:
		EnumManager.MainStat.Health:
			take_damage(damage)

func take_damage(damage: float) -> void:
	current_health -= damage

	var floating_damage = damage_ui.instantiate()
	floating_damage.global_position = global_position
	floating_damage.damage = -damage	
	get_tree().current_scene.add_child(floating_damage)

	if current_health <= 0:
		die()

func die():
	is_dead = true
	is_dying = true
	sprite.play("dying")

func revive():
	is_dying = false
	sprite.play("revive")


func _on_sprite_animation_finished() -> void:
	if is_dying:
		sprite.play("dead")
	else:
		sprite.play("idle")
		is_dead = false
		current_health = 1
