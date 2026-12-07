extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var SPEED = 300.0
const JUMP_VELOCITY = -400.0

var sprite_scale := 1


func _physics_process(delta: float):
	_move_keyboard()


func _move_keyboard():
	var direction := Input.get_vector("left", "right", "up", "down")
	
	if Input.is_action_pressed("Shift"):
		SPEED = 600
	else:
		SPEED = 300
	if direction.x > 0:
			animated_sprite.scale.x = sprite_scale
	elif direction.x < 0:
			animated_sprite.scale.x = -sprite_scale
	
	if direction:
		velocity = direction * SPEED
		animated_sprite.play("walk")
	else:
		velocity = Vector2.ZERO
		animated_sprite.play("idle")
	
	move_and_slide()
