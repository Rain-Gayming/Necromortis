extends CharacterBody2D

@export var movement_speed: float
@export var sprite: AnimatedSprite2D

func _process(delta: float) -> void:
	var direction = Input.get_vector("movement_left", "movement_right", "movement_up", "movement_down")
	
	if direction.x < 0:
		sprite.flip_h = true
	else:
		sprite.flip_h = false
	
	velocity = direction * movement_speed  
	move_and_slide()
