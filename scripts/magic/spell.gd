class_name Spell
extends Resource 

@export_group("Spell Info")
@export var spell_name: String
@export var spell_icon: Texture2D

@export_group("Spell Stats")
@export var spell_cost: float
@export var is_homing: bool
@export var speed: float
@export var effects: Array[Effect]
