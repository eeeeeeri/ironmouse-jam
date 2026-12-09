extends Node2D
class_name BaseBullet


@export var damage		: float
@export var move_speed	: float


func _process(delta: float) -> void:
	position += transform.x * move_speed * delta
