extends State

@export var idle_state: State

@export var roll_duration: float = 0.24
@export var roll_speed_mult: float = 1.8

var direction: Vector2
var timer

func enter_state() -> void:
	
	if !move_component.get_movement_direction():
		var forward : Vector3 = parent.global_transform.basis.z
		direction = Vector2(forward.x, forward.z)
	else:
		direction = move_component.get_movement_direction()
	
	timer = Timer.new()
	timer.wait_time = roll_duration
	timer.one_shot = true
	timer.autostart = false
	
	timer.timeout.connect(_on_timer_timeout)
	
	add_child(timer)
	timer.start()
	
	# play animation
	animations.play("Dive")

func _on_timer_timeout():
	switch_state.emit(idle_state)

func physics_update(_delta:float) -> void:
	
	var move_speed = parent.stats.move_speed
	
	parent.velocity.x = direction.x * move_speed * roll_speed_mult
	parent.velocity.z = direction.y * move_speed * roll_speed_mult
	
	parent.move_and_slide()
