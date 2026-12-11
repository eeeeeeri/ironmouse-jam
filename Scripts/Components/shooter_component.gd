class_name ShooterComponent extends Node


@export var attack_timer : Timer
@export var muzzle : Marker2D
@export var bullet_scene : PackedScene

@export var bullet_speed : float

func shoot(target_position: Vector2):
	var bullet = bullet_scene.instantiate()
	bullet.global_position = muzzle.global_position
	bullet.rotation = (muzzle.global_position - target_position).angle()
	bullet.speed = bullet_speed
	get_tree().root.get_child(0).add_child(bullet)
