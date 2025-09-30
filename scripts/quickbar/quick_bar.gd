extends Node

@export var quick_slots:  Array[QuickBarSlot]
@export var background_slots:  Array[TextureRect]
@export var slot_selected_icon: Texture2D
@export var slot_default_icon: Texture2D
@export var quickslot_label: Label

func _process(_delta):
	if Input.is_action_just_pressed("quickslot_1"):
		quick_slots[0].clicked()
		set_slot_icon_selected(0)
	if Input.is_action_just_pressed("quickslot_2"):
		quick_slots[1].clicked()	
		set_slot_icon_selected(1)
	if Input.is_action_just_pressed("quickslot_3"):
		quick_slots[2].clicked()	
		set_slot_icon_selected(2)
	if Input.is_action_just_pressed("quickslot_4"):
		quick_slots[3].clicked()	
		set_slot_icon_selected(3)
	if Input.is_action_just_pressed("quickslot_5"):
		quick_slots[4].clicked()
		set_slot_icon_selected(4)

func set_slot_icon_selected(id: int):
	if quick_slots[id].slottable == null:
		return
	
	quickslot_label.render(quick_slots[id].slottable.spell.spell_name)
	for slot in  background_slots:
		slot.texture = slot_default_icon
	
	background_slots[id].texture = slot_selected_icon
