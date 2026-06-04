extends Node
class_name HealthComponent

signal died
signal health_changed(current: float , max_health : float)

var stats: CharacterStats
var current_health : float

func _ready() -> void:
	stats = get_parent().stats
	current_health = stats.max_health

func damage(amount : float) -> void:
	current_health = clamp(current_health - amount , 0.0 , stats.max_health)
	_emit()
	if current_health == 0.0:
		died.emit()
	

func heal(amount: float) -> void:
	current_health = clamp(current_health + amount , 0.0 , stats.max_health)
	_emit()

func _emit() ->void:
	health_changed.emit(current_health , stats.max_health)
	print("HP: %d / %d" % [current_health,stats.max_health])
