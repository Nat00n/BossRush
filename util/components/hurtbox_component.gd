extends Area3D
class_name HurtboxComponent

signal hit_received(amount: int, source: Node)

@export var health_component: HealthComponent

func receive_hit(amount: int, source: Node) -> void:
	#print("recieve", source.name)
	hit_received.emit(amount, source)
	if health_component:
		health_component.take_damage(amount, source)
