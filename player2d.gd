extends CharacterBody2D

@export var walk_speed: float = 250.0
@export var run_speed: float = 500.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D



#make coin and bullet
	
func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("move left", "move right", "move up", "move down")
	velocity = direction * walk_speed
	move_and_slide()
	
	if direction.x != 0:
		sprite.flip_h = direction.x < 0
	if direction.y != 0:
		if direction.y > 0:
			sprite.play("walk_down_anim")
		if direction.y < 0:
			sprite.play("walk_up_anim")
	if direction == Vector2.ZERO:
		sprite.play("idle_right_anim")
	else:
		sprite.play("walk_right_anim")
	
	
	

##NOTATKI
#jak chcemy przeskalować wektor to go mnożymy
