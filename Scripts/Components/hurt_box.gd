class_name HurtBox extends Area2D

signal got_hit(hitbox: HitBox)

@onready var stagger_timer: Timer = $StaggerTimer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D


func _on_area_entered(area: Area2D) -> void:
	if area is HitBox:
		got_hit.emit(area)
		collision_shape_2d.set_deferred('disabled',true)
		stagger_timer.start()


func _on_stagger_timer_timeout() -> void:
	collision_shape_2d.set_deferred('disabled',false)
