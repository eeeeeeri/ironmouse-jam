class_name BaseTower extends Node2D

@onready var health_component: HealthComponent = %HealthComponent
@onready var hurt_box: Area2D = $HurtBox

@onready var muzzle: Marker2D = $Muzzle
@onready var attack_timer: Timer = $AttackTimer
@onready var attack_area: Area2D = $AttackArea
@onready var area_shape: CollisionShape2D = $AttackArea/AreaShape

@export var atk_speed := 2.0


func _ready() -> void:
	attack_timer.wait_time = atk_speed
	attack_timer.start()


func _on_attack_timer_timeout() -> void:
	pass


func _on_health_component_dead() -> void:
	queue_free()


func _on_health_component_health_changed(current: float, max: float) -> void:
	print('(%d/%d)' % [current, max])


func _on_hurt_box_got_hit(hitbox: HitBox) -> void:
	health_component.damage(hitbox.damage)
