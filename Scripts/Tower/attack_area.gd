class_name AttackArea extends Area2D

signal updated_enemy_queue(queue : Array[Enemy])

var enemy_queue : Array[Enemy] = []


func _on_body_entered(body: Node2D) -> void:
	if body is Enemy:
		enemy_queue.append(body)
		_emit()


func _on_body_exited(body: Node2D) -> void:
	if body is Enemy:
		enemy_queue.erase(body)
		_emit()


func _emit():
	updated_enemy_queue.emit(enemy_queue)
