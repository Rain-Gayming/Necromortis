extends Node2D 

@export var cursor_sprite: TextureRect 
@export var cursor_sprite_normal: Texture2D 

var is_locked: bool
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	SignalManager.scale_cursor.connect(scale_cursor)

func _process(delta):
	if not is_locked:	
		cursor_sprite.global_position = lerp(cursor_sprite.global_position, get_global_mouse_position(), 16.5 * delta)

func scale_cursor(size: Vector2, lock_position: Vector2, should_lock: bool):
	cursor_sprite.size = size
	print(lock_position)
	if should_lock:  
		is_locked = true
		cursor_sprite.position = lerp(cursor_sprite.position, lock_position, 16.5 * get_process_delta_time())
	else:
		is_locked = false
