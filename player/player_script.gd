extends CharacterBody3D

@export var stats: character_stats

@onready var state_machine: StateMachine = $StateMachine
@onready var animations: AnimationPlayer = $"3DGodotRobot/AnimationPlayer"
@onready var move_component: Node = $MoveComponent
@onready var health_component: HealthComponent = $HealthComponent

var last_movement_direction: Vector2 = Vector2(0,-1)

func _ready() -> void:
	state_machine.init(self, animations, move_component)
	health_component.health_empty.connect(_on_health_empty)

func _physics_process(delta: float) -> void:
	
	if velocity.length() > 0.01:
		var target_rotation = atan2(velocity.x, velocity.z)
		rotation.y = lerp_angle(rotation.y, target_rotation, delta * 8.0)   

func _on_health_empty(source: Node) -> void:
	if GlobalDebug.debug:
		print("died to: ", source)
	self.queue_free()
