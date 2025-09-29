class_name PlayerStatManager
extends StatManager

func die():
	super()
	print("i am dead")
	RandomGeneration.new_world()
