extends Node2D 

@export var cursor_sprite: TextureRect 
@export var cursor_sprite_normal: Texture2D 

var is_locked: bool
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	SignalManager.interactable_cursor.connect(interactable_cursor)

func _process(delta):
	cursor_sprite.global_position = lerp(cursor_sprite.global_position, get_global_mouse_position(), 16.5 * delta)

# intended for scaling or locking the cursor based on if an interactable object is hovered
func interactable_cursor(_should_lock: bool):
	pass
