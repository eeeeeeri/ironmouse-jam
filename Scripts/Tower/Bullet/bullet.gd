class_name Bullet extends Sprite2D


var speed := 120.0

func _physics_process(delta: float) -> void:
	global_position += Vector2(-1, 0).rotated(rotation) * speed * delta


func _on_hit_box_hit() -> void:
	queue_free()


func _on_despawn_timer_timeout() -> void:
	queue_free()
