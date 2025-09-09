extends Interactable

@export var is_harvested: bool
@export var item: ContainerItem
var amount 

@export_group("Sprites")
@export var normal_sprite: Texture2D
@export var harvested_sprite: Texture2D
@export var sprite: Sprite2D

@export_group("Harvest Time")
@export var harvest_timer: float
@export var harvest_length: float

func _ready() -> void:
	if item.amount == 0:
		item.amount = 1
	amount = item.amount

func _process(delta):
	super(delta)
	# if harvested lower the timer, if the timers zero respawn the item
	if is_harvested:
		harvest_timer -= delta
		if harvest_timer <= 0:
			harvest_timer = 0
			is_harvested = false
			sprite.texture = normal_sprite

func interact():
	if is_harvested:
		return

	super()
	
	var new_item = ContainerItem.new()
	new_item.amount = amount 
	new_item.item = item.item


	SignalManager.emit_player_add_item(new_item)
	sprite.texture = harvested_sprite
	is_harvested = true
	harvest_timer = harvest_length
