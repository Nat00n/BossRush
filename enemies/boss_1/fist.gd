extends Node3D

@onready var hitbox_component: HitboxComponent = $HitboxComponent

@export var damage : int = 1

var attacking : bool = false

func _process(_delta: float) -> void:
	if attacking:
		hitbox_component.monitoring = true
	else:
		hitbox_component.monitoring = false

func get_damage() -> int:
	return damage
