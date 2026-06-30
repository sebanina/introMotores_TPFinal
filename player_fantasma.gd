extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var speed = 150 

func _physics_process(delta: float) -> void:
	var input_direction = Input.get_vector("left", "right", "up", "down")
	
	velocity = input_direction * speed
	move_and_slide()
	#direcciones
	if input_direction != Vector2.ZERO:
		animated_sprite_2d.play("move")
		if input_direction.x < 0:
			animated_sprite_2d.flip_h = true 
		elif input_direction.x > 0:
			animated_sprite_2d.flip_h = false   
	else:
		animated_sprite_2d.play("idle")
