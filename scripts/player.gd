extends CharacterBody2D


const acceleration = 30.0
const maxSpeed = 600
const friction = 20
var PlayerInput : Vector2


func _physics_process(delta: float) -> void:
	PlayerInput = get_input()
	velocity.x += PlayerInput.x * acceleration
	velocity.y += PlayerInput.y * acceleration
	
	velocity.x -= (velocity.x/friction)
	velocity.y -= (velocity.y/friction)
	
	if velocity.x > maxSpeed:
		velocity.x = maxSpeed
	elif velocity.x < -maxSpeed:
		velocity.x = -maxSpeed
	
	if velocity.y > maxSpeed:
		velocity.y = maxSpeed
	elif velocity.y < -maxSpeed:
		velocity.y= -maxSpeed

	move_and_slide()
	
func get_input():
	var input: Vector2
	input.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	input.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	return input.normalized()
