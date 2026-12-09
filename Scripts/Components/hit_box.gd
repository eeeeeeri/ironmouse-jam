class_name HitBox extends Area2D

signal hit

@export var damage := 1.0


func _on_area_entered(area: Area2D) -> void:
	if area is HurtBox:
		hit.emit()
