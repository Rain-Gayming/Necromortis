class_name EnemyManager
extends EntityManager 

@export var interactable_loot: Area2D 

func _process(_delta: float) -> void:
	collider.disabled = is_dead

func die():
	super()
	interactable_loot.process_mode = Node.PROCESS_MODE_ALWAYS

func revive():
	super()
	interactable_loot.process_mode = Node.PROCESS_MODE_DISABLED
