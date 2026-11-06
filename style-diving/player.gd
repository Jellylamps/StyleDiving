extends CharacterBody3D


const SPEED = 5.0
@onready var left_hand = $Left_Hand
@onready var right_hand = $Right_Hand
@onready var left_foot = $Left_Foot
@onready var right_foot = $Right_Foot

func _ready() -> void:
	left_hand.key = "left_hand"
	right_hand.key = "right_hand"
	left_foot.key = "left_foot"
	right_foot.key = "right_foot"
	
	left_hand.bounds = [-2.0, -0.5, -1.5, -0.5]
	right_hand.bounds = [0.5, 2.0, -1.5, -0.5]
	left_foot.bounds = [-1.5, -0.5, 0.8, 2.0]
	right_foot.bounds = [0.5, 1.5, 0.8, 2.0]


func _physics_process(_delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction and !Input.is_action_pressed("left_hand") and !Input.is_action_pressed("right_hand") and !Input.is_action_pressed("left_foot") and !Input.is_action_pressed("right_foot"):
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
