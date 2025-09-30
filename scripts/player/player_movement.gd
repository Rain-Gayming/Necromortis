class_name PlayerMovement
extends CharacterBody2D

@export var movement_speed: float
@export var sprite: AnimatedSprite2D
@export var dust_effect: AnimatedSprite2D
@export var combat_manager: PlayerCombatManager
var has_flipped: bool

func _ready():
	player_start_update(RandomGeneration.start * (16 * 16))

func player_start_update(new_position: Vector2i):
	position = new_position
	print(new_position)

func _process(delta: float) -> void:
	if combat_manager.is_attacking: 
		return

	var direction = Input.get_vector("movement_left", "movement_right", "movement_up", "movement_down")
		
	if direction.x < 0:
		has_flipped = true
	elif direction.x > 0:
		has_flipped = false
	sprite.flip_h = has_flipped
	
	if direction.x != 0.0 or direction.y != 0:
		sprite.play("walking_horizontal")
		dust_effect.visible = true
		dust_effect.play("puff")
	else:
		sprite.play("idle")	
	velocity = direction * movement_speed  
	move_and_slide()


func _on_walk_effect_animation_finished() -> void:
	dust_effect.visible = false


func _on_player_sprite_animation_finished() -> void:
	if sprite.animation == "melee_attack":
		combat_manager.is_attacking = false
		combat_manager.melee_attack_box.set_deferred("disabled", false)	
