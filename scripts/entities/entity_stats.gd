class_name EntityStats
extends Resource

@export var walk_speed: float

@export_group("Detection")
@export var hearing_range: float
@export var sight_range: float

@export_group("following")
@export var follow_distance: float

@export_group("Resources")
@export var max_health: float

@export_group("Combat")
@export var attack_range: float
@export var melee_damage: int
@export var attack_type: EnumManager.AttackType
