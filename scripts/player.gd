extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -450.0
const DASH_SPEED = 350
var is_dashing: = false
var can_dash: = true
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var audio_stream_player: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _physics_process(delta: float) -> void:
	#adding gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# handling jump.
	if Input.is_action_just_pressed("jump") and is_on_floor() and not is_dashing:
		velocity.y = JUMP_VELOCITY
		audio_stream_player.play()
	# getting direction : -1, 0, 1
	var direction := Input.get_axis("move_left", "move_right")
	
	# flipping the sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	# playing animations
	if is_on_floor():
		if direction > 0 or direction < 0:
			animated_sprite.play("run")
		if direction == 0:
			animated_sprite.play("idle")
	else:
		animated_sprite.play("jump")
	
	# apply movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	
	#adding gravity if not dashing
	if not is_on_floor() and not is_dashing:
		velocity += get_gravity() * delta
		
	if is_on_floor():
		can_dash = true
		
	if Input.is_action_just_pressed("dash") and can_dash and not is_dashing:
		dash_start()
		animated_sprite.play("roll")
		#handling direction while dashing
		var dash_dir = direction
		if dash_dir == 0:
			if animated_sprite.flip_h :
				dash_dir = -1
			else:
				dash_dir = 1
				
		velocity.x = dash_dir * DASH_SPEED
		velocity.y = 0
		
	if is_dashing:
		if not is_on_floor:
			velocity += get_gravity() * delta
			
		move_and_slide()
		
func dash_start():
	is_dashing = true
	can_dash = false
	velocity.y = 0
	await get_tree().create_timer(0.3).timeout
	is_dashing = false
	
	await get_tree().create_timer(1.5).timeout
	can_dash = true 
	
	
