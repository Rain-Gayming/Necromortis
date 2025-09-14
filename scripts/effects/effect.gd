class_name Effect
extends Resource

@export_group("Effect Information")
@export var effect_name: String
@export var effect_range: int 
@export var effect_duration: int 
@export var min_magnitude: int
@export var max_magnitude: int
@export var activation: EnumManager.EffectActivation 

func trigger(entity_manager: EntityManager): 
	print("I have triggered on " + entity_manager.name)
