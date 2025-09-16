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

	# if rendering, lower the timer and move the position
	if is_rendering:
		render_timer -= delta
		position.y = lerpf(position.y, starting_pos.y + y_offset, 8.25 * delta)

	#if not rendering set the position to the start
	if render_timer <= 0:
		is_rendering = false
		position = starting_pos

func render(render_text: String):
	# set the position to the start
	position = starting_pos

	# set the text
	text = render_text
	
	# start rendering the text
	is_rendering = true 
	render_timer = render_length
	

