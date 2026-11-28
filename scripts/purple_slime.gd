extends Node2D
@onready var ray_cast_up: RayCast2D = $AnimatedSprite2D/RayCastUp
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _process(delta):
	if ray_cast_up.is_colliding():
		animation_player.play("death")
		
