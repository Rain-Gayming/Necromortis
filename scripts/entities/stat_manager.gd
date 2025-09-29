class_name StatManager
extends Node

@export var parent: Node2D
@export var sprite: AnimatedSprite2D
@export var entity_manager: EntityManager

@export_group("Stats")
@export_group("Stats/Health")
@export var is_dead: bool # actual is dead flag
@export var is_dying: bool # animation trigger
@export var max_health: float
@export var base_health: float
@export var current_health: float
@export var health_regeneration: float
@export var base_health_regeneration: float

@export_group("Stats/Mana")
@export var max_mana: float
@export var base_mana: float
@export var current_mana: float
@export var mana_regeneration: float
@export var base_mana_regeneration: float

@export_group("UI")
@export var damage_ui: PackedScene

func _ready() -> void:
	max_health = base_health 
	max_mana = base_mana 
	health_regeneration = base_health_regeneration
	mana_regeneration = base_mana_regeneration
	current_health = max_health
	current_mana = max_mana

func damage_main_stat(main_stat: EnumManager.MainStat, damage: int):
	match main_stat:
		EnumManager.MainStat.Health:
			change_health(damage)
		EnumManager.MainStat.Mana:
			change_mana(damage)

func change_health(change: float) -> void:
	if current_health <= 0:
		return

	current_health += change 


	var floating_damage = damage_ui.instantiate()
	floating_damage.global_position = parent.global_position
	floating_damage.damage = change 
	get_tree().current_scene.add_child(floating_damage)
	
	if current_health >= max_health:
		current_health = max_health

	if current_health <= 0:
		die()

func change_mana(change: float) -> void:
	current_mana += change 
	
	if current_mana >= max_mana:
		current_mana = max_mana

func die():
	is_dead = true
	is_dying = true
	sprite.play("dying")

func revive():
	if not is_dead:
		return
	
	is_dying = false
	sprite.play("revive")
	is_dead = false

func _on_sprite_animation_finished() -> void:
	if is_dying:
		sprite.play("dead")
	else:
		sprite.play("idle")
		current_health = 1
