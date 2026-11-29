extends State

@onready var player : CharacterBody3D = owner

@export var move_state: State

func enter_state() -> void:
	pass # play animation

func update(_delta: float) -> void:
	if Input.get_vector("move_left","move_right","move_up","move_down") != Vector2.ZERO:
		switch_state.emit(move_state)
