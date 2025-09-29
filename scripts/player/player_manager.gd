class_name PlayerManager	
extends EntityManager 

func new_upgrade():
	spell_dmg_buff = 0
	spell_cost_buff = 0
	spell_speed_buff = 0
	speed_buff = 0
	for upgrade in upgrades:
		upgrade.trigger(self)
