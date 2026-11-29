extends State

@onready var player: CharacterBody3D = owner

@export var idle_state: State

var move_speed : float

func enter_state() -> void:
	# play animation
	pass

func physics_update(_delta: float) -> void:
	
	move_speed = player.move_speed
	
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	player.velocity.x = direction.x * move_speed
	player.velocity.z = direction.y * move_speed
	
	player.move_and_slide()
	
	if player.velocity == Vector3.ZERO and direction == Vector2.ZERO:
		switch_state.emit(idle_state)
