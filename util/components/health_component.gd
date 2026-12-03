extends Node
class_name HealthComponent

signal health_changed(current: float, max: float)
signal damaged(amount: float, source: Node)
signal healed(amount: float)
signal health_empty(source: Node)

var stats: character_stats
var current_health: float

func _ready() -> void:
	stats = owner.stats
	current_health = stats.max_health
	self.health_changed.connect(_on_health_changed)

func take_damage(amount: float, source: Node) -> void:
	if GlobalDebug.debug:
		print("Health taken damage: ", amount, " by: ", source.name)

	if current_health <= 0:
		return

	current_health = max(current_health - amount, 0.0)
	damaged.emit(amount, source)
	health_changed.emit(current_health, stats.max_health)
	if current_health <= 0:
		health_empty.emit(source)

func heal(amount: float, source: Node) -> void:
	if GlobalDebug.debug:
		print("Health heal damage: ", amount, " by: ", source.name)
	
	if current_health <= 0:
		return
	
	var max_hp : int = stats.max_health
	current_health = min(current_health + amount, max_hp)
	healed.emit(amount)
	health_changed.emit(current_health, max_hp)

func _on_health_changed(current: float, max_hp: float) -> void:
	if GlobalDebug.debug:
		print(owner.name, " health: ", current, " / ", max_hp)
