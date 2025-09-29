class_name EntityManager
extends Node2D

@export var combat_manager: CombatManager
@export var entity: Entity
@export var state_machine: StateMachine
@export var stat_manager: StatManager
@export var entity_stats: EntityStats

@export_group("Upgrades")
@export var upgrades: Array[Upgrade]

@export_group("Upgrades/Spells")
@export var spell_dmg_buff: float
@export var spell_cost_buff: float
@export var spell_speed_buff: float
@export var spell_range_buff: float

@export_group("Upgrades/General")
@export var speed_buff: float

@export_group("Upgrades/Stats")
@export var health_buff: float
@export var health_regen_buff: float
@export var mana_buff: float
@export var mana_regen_buff: float

func upgrades_changed():
	spell_dmg_buff = 0
	spell_cost_buff = 0
	spell_speed_buff = 0
	spell_range_buff = 0

	speed_buff = 0

	health_buff = 0	
	health_regen_buff = 0	
	mana_buff = 0	
	mana_regen_buff = 0	

	for upgrade in upgrades:
		upgrade.trigger(self)
	
	stat_manager.health_regeneration = stat_manager.base_health_regeneration + health_regen_buff
	stat_manager.max_health = stat_manager.base_health + health_buff

