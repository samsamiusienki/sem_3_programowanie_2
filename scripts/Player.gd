extends CharacterBody2D

#player movement speed
@onready var speed = 50
@onready var animation_sprite = $AnimatedSprite2D

#direction and animation to be updated throught game state
var new_direction = Vector2(0,1) #only move one spaces?
var animation
var is_attacking = false


#movement function
func _physics_process(delta: float) -> void:
	#get player input
	var direction: Vector2
	direction.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	direction.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	#if input is digital, normalize for it for diagonal movement
	if abs(direction.x) == 1 and abs(direction.y) == 1:
		direction = direction.normalized()
		
	#sprinting
	if Input.is_action_pressed("ui_sprint"):
		speed = 100
	elif Input.is_action_just_released("ui_sprint"):
		speed = 50
		
	#apply movement if the player is not attacking
	var movement = speed * direction * delta
	
	if is_attacking == false:
		#moves our player around while enforcing collissions
		move_and_collide(movement)
		player_animations(direction)
	
#player animations function
func player_animations(direction : Vector2):
	#Vector2.ZERO is the shorthand for writing Vector2(0, 0)
	#so it being NOT Vector2(0,0) means we are moving
	if direction != Vector2.ZERO:
		new_direction = direction
		#play walk animation
		animation = "walk_" + returned_direction(new_direction)
		animation_sprite.play(animation)
	else:
		#Vector2(0,0) means we are still so idle animacja
		animation = "idle_" + returned_direction(new_direction)
		animation_sprite.play(animation)
	
#animation direction function
func returned_direction(direction : Vector2):
	#it normalizes the direction vector
	var normalized_direction = direction.normalized()
	var default_return = "side"
	
	if normalized_direction.y > 0:
		return "down"
	if normalized_direction.y < 0:
		return "up"
	elif normalized_direction.x > 0:
		#right
		$AnimatedSprite2D.flip_h = false
		return "side"
	elif normalized_direction.x < 0:
		#flip the animation for reusability (left)
		$AnimatedSprite2D.flip_h = true
		return "side"
		
	#default value is empty
	return default_return

func _input(event):
	#input event for our attacking, i.e. our shooting
	if event.is_action_pressed("ui_attack"):
		#attacking animation
		is_attacking = true
		animation = "attack_" + returned_direction(new_direction)
		animation_sprite.play(animation)
		
	


func _on_animated_sprite_2d_animation_finished() -> void:
	is_attacking = false
