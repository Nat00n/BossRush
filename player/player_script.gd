extends CharacterBody3D

@export var stats: character_stats

@onready var state_machine: StateMachine = $StateMachine
@onready var animations: AnimationPlayer = $"3DGodotRobot/AnimationPlayer"
@onready var move_component: Node = $MoveComponent

var last_movement_direction: Vector2 = Vector2(0,-1)

func _ready() -> void:
	state_machine.init(self, animations, move_component)

func _physics_process(delta: float) -> void:
	
	if velocity.length() > 0.01:
		# Instantly face the direction of movement
		#look_at(global_position + velocity, Vector3.UP)
		
		# OR for smooth rotation:
		var target_rotation = atan2(velocity.x, velocity.z)
		rotation.y = lerp_angle(rotation.y, target_rotation, delta * 5.0)   
