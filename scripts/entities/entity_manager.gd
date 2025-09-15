class_name EntityManager
extends Node2D

@export var collider: CollisionShape2D 
@export var hit_collider: Area2D 
@export var interactable_loot: Area2D 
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

func _process(_delta: float) -> void:
	collider.disabled = is_dead

func damage_main_stat(main_stat: EnumManager.MainStat, damage: int):
	match main_stat:
		EnumManager.MainStat.Health:
			change_health(damage)

func change_health(change: float) -> void:
	current_health += change 

	var floating_damage = damage_ui.instantiate()
	floating_damage.global_position = global_position
	floating_damage.damage = change 
	get_tree().current_scene.add_child(floating_damage)
	
	if current_health >= max_health:
		current_health = max_health

	if current_health <= 0:
		die()

func die():
	is_dead = true
	is_dying = true
	interactable_loot.process_mode = Node.PROCESS_MODE_ALWAYS
	sprite.play("dying")

func revive():
	is_dying = false
	interactable_loot.process_mode = Node.PROCESS_MODE_DISABLED
	sprite.play("revive")


func _on_sprite_animation_finished() -> void:
	if is_dying:
		sprite.play("dead")
	else:
		sprite.play("idle")
		is_dead = false
		current_health = 1
