extends State

@export var move_state: State
@export var roll_state: State

func enter_state() -> void:
	animations.play("Idle")

func update(_delta: float) -> void:
	if Input.get_vector("move_left","move_right","move_up","move_down") != Vector2.ZERO:
		switch_state.emit(move_state)
	
	if move_component.wants_roll():
		switch_state.emit(roll_state)
