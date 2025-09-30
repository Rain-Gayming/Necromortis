extends Node2D 

@export var cursor_sprite: TextureRect 
@export var cursor_sprite_normal: Texture2D 

var is_locked: bool
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	SignalManager.interactable_cursor.connect(interactable_cursor)

func _process(delta):
	var new_mouse_pos = get_global_mouse_position() - (cursor_sprite.size / 2)
	cursor_sprite.global_position = new_mouse_pos 

# intended for scaling or locking the cursor based on if an interactable object is hovered
func interactable_cursor(_should_lock: bool):
	pass
