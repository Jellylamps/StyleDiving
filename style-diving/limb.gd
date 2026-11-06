extends CharacterBody3D


const SPEED = 2.0
var key = ""
var bounds = [-2.0, 2.0, -3.0, 3.0]


func _physics_process(_delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction and Input.is_action_pressed(key):
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	position.x = min(max(bounds[0], position.x), bounds[1])
	position.z = min(max(bounds[2], position.z), bounds[3])

	move_and_slide()
