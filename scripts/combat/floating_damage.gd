extends Label 

@export var damage: float
@export var destroy_timer: float = 0.5
var max_y: float

func _ready() -> void:
	print("spawned")
	text = var_to_str(damage)
	
	# gets a random x position and offsets the position by that
	var rand_x_offset = randf_range(-15, 0)
	position.x += rand_x_offset
	
	# gets a random y position and offsets the position by that
	var rand_y_offset = randf_range(-15, 15)
	position.y += rand_y_offset
	
	max_y = position.y - 25.0

	if damage < 0:
		add_theme_color_override("font_color", Color.RED)
	else:
		add_theme_color_override("font_color", Color.GREEN)

func _process(delta: float) -> void:

	# move the text up over time
	position = lerp(position, Vector2(position.x, max_y), 8.25 * delta)
	
	# if the timer is less than 0 destry it
	destroy_timer -= delta
	if destroy_timer <= 0:
		queue_free()
