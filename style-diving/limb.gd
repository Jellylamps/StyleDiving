extends CharacterBody3D


const SPEED = 2.0
var key = ""
var bounds = [-2.0, 2.0, -3.0, 3.0]
var enabled = true


func _physics_process(_delta: float) -> void:
	eval_keys()

	move_and_slide()


func eval_keys() -> void:
	if Input.is_action_pressed(key) and enabled:
		if Input.is_action_just_pressed("left"):
			position.x -= 0.5
		if Input.is_action_just_pressed("right"):
			position.x += 0.5
		if Input.is_action_just_pressed("up"):
			position.z -= 0.5
		if Input.is_action_just_pressed("down"):
			position.z += 0.5
	position.x = min(max(bounds[0], position.x), bounds[1])
	position.z = min(max(bounds[2], position.z), bounds[3])
