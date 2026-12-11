extends CharacterBody3D


@onready var left_hand = $Left_Hand
@onready var right_hand = $Right_Hand
@onready var left_foot = $Left_Foot
@onready var right_foot = $Right_Foot
@onready var mesh = $MeshInstance3D
@onready var good = $Good

var bounds = [-10.0, 10.0, -3.0, 4.0]
var left_hand_bounds = [-2.0, -0.5, -2.0, -0.5]
var right_hand_bounds = [0.5, 2.0, -2.0, -0.5]
var left_foot_bounds = [-1.5, -0.5, 1.0, 2.5]
var right_foot_bounds = [0.5, 1.5, 1.0, 2.5]


func _physics_process(delta: float) -> void:
	pass

func get_pose() -> Array:
	return [position,
			left_hand.position,
			right_hand.position,
			left_foot.position,
			right_foot.position]

func randomize() -> void:
	position.x = randi_range(bounds[0], bounds[1])
	position.z = randi_range(bounds[2], bounds[3])
	left_hand.position.x = (float (randi_range(2*left_hand_bounds[0], 2*left_hand_bounds[1])))/2
	left_hand.position.z = (float (randi_range(2*left_hand_bounds[2], 2*left_hand_bounds[3])))/2
	right_hand.position.x = (float (randi_range(2*right_hand_bounds[0], 2*right_hand_bounds[1])))/2
	right_hand.position.z = (float (randi_range(2*right_hand_bounds[2], 2*right_hand_bounds[3])))/2
	left_foot.position.x = (float (randi_range(2*left_foot_bounds[0], 2*left_foot_bounds[1])))/2
	left_foot.position.z = (float (randi_range(2*left_foot_bounds[2], 2*left_foot_bounds[3])))/2
	right_foot.position.x = (float (randi_range(2*right_foot_bounds[0], 2*right_foot_bounds[1])))/2
	right_foot.position.z = (float (randi_range(2*right_foot_bounds[2], 2*right_foot_bounds[3])))/2

func color_grade(pose) -> void:
	if pose[0] == position:
		mesh.hide()
		good.show()
	else:
		mesh.show()
		good.hide()
	if pose[1] == left_hand.position: left_hand.green()
	else: left_hand.red()
	if pose[2] == right_hand.position: right_hand.green()
	else: right_hand.red()
	if pose[3] == left_foot.position: left_foot.green()
	else: left_foot.red()
	if pose[4] == right_foot.position: right_foot.green()
	else: right_foot.red()
