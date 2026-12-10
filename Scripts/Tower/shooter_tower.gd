class_name ShooterTower extends Node2D

@onready var health_component: HealthComponent = %HealthComponent
@onready var shooter_component: ShooterComponent = $ShooterComponent
@onready var hurt_box: Area2D = $HurtBox

@onready var muzzle: Marker2D = $Muzzle
@onready var attack_timer: Timer = $AttackTimer
@onready var attack_area: Area2D = $AttackArea

@export var atk_speed := 2.0

var target : Enemy
var has_enemy_in_range := false
var enemy_queue : Array[Enemy] = []


func _ready() -> void:
	attack_timer.wait_time = atk_speed
	attack_timer.start()


func _on_attack_timer_timeout() -> void:
	if has_enemy_in_range:
		shooter_component.shoot(target.global_position)


func _on_health_component_dead() -> void:
	queue_free()


func _on_health_component_health_changed(current: float, max_health: float) -> void:
	print('(%d/%d)' % [current, max_health])


func _on_hurt_box_got_hit(hitbox: HitBox) -> void:
	if hitbox.get_parent() is Enemy:
		health_component.damage(hitbox.damage)


func _on_attack_area_updated_enemy_queue(queue: Array[Enemy]) -> void:
	enemy_queue = queue
	if enemy_queue.is_empty(): has_enemy_in_range = false
	else: has_enemy_in_range = true
	if has_enemy_in_range:
		target = enemy_queue[0]
