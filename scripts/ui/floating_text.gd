extends Label 

@export var starting_pos: Vector2
@export var y_offset: float
@export var is_rendering: bool

@export_group("Timer")
@export var render_timer: float
@export var render_length: float


func _ready() -> void:
	starting_pos = position

func _process(delta: float) -> void:
	visible = is_rendering

	if is_rendering:
		render_timer -= delta
		position.y = lerpf(position.y, starting_pos.y + y_offset, 8.25 * delta)
	
	if render_timer <= 0:
		is_rendering = false
		position = starting_pos

func render(render_text: String):
	position = starting_pos
	is_rendering = true 
	render_timer = render_length
	text = render_text

