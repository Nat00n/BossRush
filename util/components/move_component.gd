extends Node

func get_movement_direction() -> Vector2:
	return Input.get_vector("move_left", "move_right", "move_up", "move_down")

func wants_roll() -> bool:
	return Input.is_action_just_pressed("roll")
