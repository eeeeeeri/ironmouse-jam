class_name Enemy extends CharacterBody2D

@onready var health_component: HealthComponent = $HealthComponent


func _on_hurt_box_got_hit(hitbox: HitBox) -> void:
	if hitbox.get_parent() is Bullet:
		health_component.damage(hitbox.damage)


func _on_health_component_dead() -> void:
	queue_free()
