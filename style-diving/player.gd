extends CharacterBody3D


@onready var left_hand = $Left_Hand
@onready var right_hand = $Right_Hand
@onready var left_foot = $Left_Foot
@onready var right_foot = $Right_Foot

var bounds = [-10.0, 10.0, -3.0, 4.0]
var enabled = true

func _ready() -> void:
	left_hand.key = "left_hand"
	right_hand.key = "right_hand"
	left_foot.key = "left_foot"
	right_foot.key = "right_foot"
	
	left_hand.bounds = [-2.0, -0.5, -2.0, -0.5]
	right_hand.bounds = [0.5, 2.0, -2.0, -0.5]
	left_foot.bounds = [-1.5, -0.5, 1.0, 2.5]
	right_foot.bounds = [0.5, 1.5, 1.0, 2.5]


func _physics_process(_delta: float) -> void:
	eval_keys()

	move_and_slide()


func eval_keys() -> void:
	if !Input.is_action_pressed("left_hand") and !Input.is_action_pressed("right_hand") and !Input.is_action_pressed("left_foot") and !Input.is_action_pressed("right_foot") and enabled:
		if Input.is_action_just_pressed("left"):
			position.x -= 1.0
		if Input.is_action_just_pressed("right"):
			position.x += 1.0
		if Input.is_action_just_pressed("up"):
			position.z -= 1.0
		if Input.is_action_just_pressed("down"):
			position.z += 1.0
	position.x = min(max(bounds[0], position.x), bounds[1])
	position.z = min(max(bounds[2], position.z), bounds[3])

func get_pose() -> Array:
	return [position,
			left_hand.position,
			right_hand.position,
			left_foot.position,
			right_foot.position]

func reset() -> void:
	position = Vector3.ZERO
	left_hand.position = Vector3(-1.0, 0.0, -1.0)
	right_hand.position = Vector3(1.0, 0.0, -1.0)
	left_foot.position = Vector3(-1.0, 0.0, 1.0)
	right_foot.position = Vector3(1.0, 0.0, 1.0)

func disable() -> void:
	enabled = false
	left_hand.enabled = false
	right_hand.enabled = false
	left_foot.enabled = false
	right_foot.enabled = false

func enable() -> void:
	enabled = true
	left_hand.enabled = true
	right_hand.enabled = true
	left_foot.enabled = true
	right_foot.enabled = true
