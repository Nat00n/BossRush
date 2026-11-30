extends State

@export var idle_state: State
@export var roll_state: State

func enter_state() -> void:
	# play animation
	animations.play("Run")
	pass

func physics_update(_delta: float) -> void:
	
	var move_speed = parent.stats.move_speed
	
	var direction : Vector2 = move_component.get_movement_direction()
	
	if direction.length() > 0:
		parent.last_movement_direction = direction
	
	parent.velocity.x = direction.x * move_speed
	parent.velocity.z = direction.y * move_speed
	
	parent.move_and_slide()
	
	if parent.velocity == Vector3.ZERO and direction == Vector2.ZERO:
		switch_state.emit(idle_state)
	
	if move_component.wants_roll():
		switch_state.emit(roll_state)
