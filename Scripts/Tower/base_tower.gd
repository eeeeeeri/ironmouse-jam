extends Node2D
class_name BaseTower

@onready var health_component: HealthComponent = %HealthComponent

@onready var muzzle: Marker2D = $Muzzle
@onready var attack_timer: Timer = $AttackTimer
@onready var attack_area: Area2D = $AttackArea
@onready var area_shape: CollisionShape2D = $AttackArea/AreaShape

@export var atk_speed := 2.0


func _ready() -> void:
	attack_timer.wait_time = atk_speed
	attack_timer.start()


func _on_attack_timer_timeout() -> void:
	health_component.damage(10)


func _on_health_component_dead() -> void:
	queue_free()


func _on_health_component_health_changed(current: float, max: float) -> void:
	print('(%d/%d)' % [current, max])
