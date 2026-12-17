extends CharacterBody3D

const SPEED = 5.0
const ACCEL = 10.0
const ROTATION = 5.0

@export var gravity = -10.0

func _physics_process(delta):
	var input_movement_vector = Vector3.ZERO
	input_movement_vector.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	input_movement_vector.z = Input.get_action_strength("back") - Input.get_action_strength("forward")
	input_movement_vector = input_movement_vector.normalized()
	
	velocity.y += gravity * delta
	velocity.x = input_movement_vector.x * SPEED
	velocity.z = input_movement_vector.z * SPEED
	
	if input_movement_vector != Vector3.ZERO:
		var target_rotation = atan2(-input_movement_vector.x, -input_movement_vector.z)
		rotation.y = lerp_angle(rotation.y, target_rotation, ROTATION * delta)
	
	move_and_slide()
