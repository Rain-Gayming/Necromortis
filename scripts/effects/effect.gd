class_name Effect
extends Resource

@export_group("Effect Information")
@export var base_effect: BaseEffect 

@export var effect_name: String
@export_range(1, 50) var effect_range: float 
@export_range(1, 300) var effect_duration: float 
@export_range(1, 300) var min_magnitude: float 
@export_range(1, 300) var max_magnitude: float 
@export var min_neg: bool
@export var max_neg: bool
@export_range(1, 500) var spawn_time: float 
@export var activation: EnumManager.EffectActivation 
@export var triggers_on_dead: bool

func trigger(target_entity_manager: EntityManager, from_entity_manager: EntityManager): 
	pass
