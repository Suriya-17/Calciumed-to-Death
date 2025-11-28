extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var ray_cast_left: RayCast2D = $RayCast_Left
@onready var ray_cast_right: RayCast2D = $RayCast_Right

var direction = -1
const SPEED = 45



func _process(delta):
	
	if ray_cast_left.is_colliding():
		direction = 1
	if ray_cast_right.is_colliding():
		direction = -1
	
	position.x += direction * SPEED * delta 
	if direction > 0:
		animated_sprite_2d.flip_h =  true
	elif direction < 0:
		animated_sprite_2d.flip_h = false
	
