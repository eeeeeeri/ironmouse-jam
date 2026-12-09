class_name HealthComponent extends Node

signal health_changed(current: float, max: float)
signal dead

@export var max_health := 10.0
var current_health := 5.0


func _ready() -> void:
	current_health = max_health


func damage(amount: float) -> void:
	current_health = clamp(current_health - amount, 0.0, max_health)
	_emit()
	if current_health <= 0.0:
		dead.emit()


func heal(amount: float) -> void:
	current_health = clamp(current_health + amount, 0.0, max_health)
	_emit()


func _emit() -> void:
	health_changed.emit(current_health, max_health)
