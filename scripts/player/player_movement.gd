class_name PlayerMovement
extends CharacterBody2D

@export var movement_speed: float
@export var sprite: AnimatedSprite2D
@export var dust_effect: AnimatedSprite2D
@export var to_flip: Node2D
@export var combat_manager: PlayerCombatManager
var has_flipped: bool

func _ready():
	SignalManager.player_start_position.connect(player_start_update)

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
	
	if has_flipped:
		to_flip.scale.x = -1
	else:
		to_flip.scale.x = 1
	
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
