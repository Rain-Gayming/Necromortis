class_name ContainerSlot
extends Button 

@export var container_ui: ContainerUI 
@export var item_in_slot: ContainerItem
@export var slot_icon: TextureRect
@export var slot_amount: Label

@export var slot_id: int

func _process(_delta: float) -> void:
	if is_hovered():
		if Input.is_action_just_pressed("input_left_mouse"):
			container_ui.slot_pressed(slot_id)

func update_ui():
	slot_icon.texture = item_in_slot.item.item_icon

	if item_in_slot.amount <= 1:
		slot_amount.visible = false
	else:
		slot_amount.visible = true
		print(item_in_slot.amount)
		slot_amount.text = var_to_str(item_in_slot.amount)

