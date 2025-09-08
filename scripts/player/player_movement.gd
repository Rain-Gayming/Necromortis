extends CharacterBody2D

@export var movement_speed: float


func _process(delta: float) -> void:
	var direction = Input.get_vector("movement_left", "movement_right", "movement_up", "movement_down")

	velocity = direction * movement_speed  
	move_and_slide()
