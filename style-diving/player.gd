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
	
	left_hand.bounds = [-2.0, -0.5, -2.0, -0.5]
	right_hand.bounds = [0.5, 2.0, -2.0, -0.5]
	left_foot.bounds = [-1.5, -0.5, 1.0, 2.5]
	right_foot.bounds = [0.5, 1.5, 1.0, 2.5]


func _physics_process(_delta: float) -> void:
	eval_keys()

	move_and_slide()


func eval_keys() -> void:
	if !Input.is_action_pressed("left_hand") and !Input.is_action_pressed("right_hand") and !Input.is_action_pressed("left_foot") and !Input.is_action_pressed("right_foot"):
		if Input.is_action_just_pressed("left"):
			position.x -= 1.0
		if Input.is_action_just_pressed("right"):
			position.x += 1.0
		if Input.is_action_just_pressed("up"):
			position.z -= 1.0
		if Input.is_action_just_pressed("down"):
			position.z += 1.0
