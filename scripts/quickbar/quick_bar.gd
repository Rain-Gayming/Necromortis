extends Node

@export var quick_slots:  Array[QuickBarSlot]


func _process(_delta):
	if Input.is_action_just_pressed("quickslot_1"):
		quick_slots[0].clicked()	
	if Input.is_action_just_pressed("quickslot_2"):
		quick_slots[1].clicked()	
	if Input.is_action_just_pressed("quickslot_3"):
		quick_slots[2].clicked()	
	if Input.is_action_just_pressed("quickslot_4"):
		quick_slots[3].clicked()	
	if Input.is_action_just_pressed("quickslot_5"):
		quick_slots[4].clicked()	
