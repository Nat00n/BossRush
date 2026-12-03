extends Area3D
class_name HitboxComponent

signal hit(hurtbox: HurtboxComponent)

var source : Node

func _ready() -> void:
	source = owner
	area_entered.connect(_on_area_entered)
	monitoring = false

func _on_area_entered(area: Area3D) -> void:
	#print("hitbox",source.name)
	if area is HurtboxComponent:
		var damage = source.get_damage() if source.has_method("get_damage") else 0.0
		area.receive_hit(damage, source)
		hit.emit(area)
