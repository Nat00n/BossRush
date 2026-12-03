extends Resource
class_name character_stats

enum stat { MAX_HEALTH, MOVE_SPEED }

@export_group("base_values")
@export var max_health: int = 3
@export var move_speed : float = 10.0
