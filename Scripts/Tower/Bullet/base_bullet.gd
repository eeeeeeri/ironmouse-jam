class_name BaseBullet extends Node2D


@export var damage		: float
@export var move_speed	: float


func _process(delta: float) -> void:
	position += transform.x * move_speed * delta
