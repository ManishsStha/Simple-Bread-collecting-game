extends Node2D

const Speed = 60
var Direction = 1
@onready var ray_castright: RayCast2D = $RayCastright
@onready var ray_castleft: RayCast2D = $RayCastleft
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ray_castright.is_colliding():
		Direction = -1
		animated_sprite_2d.flip_h = true
	if ray_castleft.is_colliding():
		Direction = 1
		animated_sprite_2d.flip_h = false
	position.x += Direction * Speed * delta
