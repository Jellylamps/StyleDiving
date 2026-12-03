extends Node3D

@onready var player = $Player
@onready var goal_shape = $GoalShape
@onready var blur = $Blur
@onready var pause_menu = $PauseMenu
@onready var resume_button = $PauseMenu/VBoxContainer/Resume
@onready var menu_button = $PauseMenu/VBoxContainer/Menu
@onready var end_menu = $EndMenu
@onready var menu_end_button = $EndMenu/VBoxContainer/Menu
@onready var quit_button = $EndMenu/VBoxContainer/Quit
@onready var end_text = $EndMenu/VBoxContainer/EndText
@onready var score_text = $HUD/BoxContainer/MarginContainer/Score
@onready var time_text = $HUD/BoxContainer/MarginContainer3/Time

var paused = false
var score = 0
var time = 100
var display_time = 0
var ending = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	reset()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.get_pose() == goal_shape.get_pose() and !paused:
		reset()
		score += 1
		score_text.text = "Score: " + str(score)
	if Input.is_action_just_pressed("pause") and !ending:
		pause()
	time -= delta
	display_time = snapped(time, 0.01)
	time_text.text = "Time: " + str(display_time)
	if time < 0:
		time = 0
		#time_text.text = "Time: 0.00"
		ending = true
		end()


func reset() -> void:
	player.reset()
	goal_shape.randomize()

func pause() -> void:
	if paused:
		blur.hide()
		pause_menu.hide()
		resume_button.disabled = true
		menu_button.disabled = true
		Engine.time_scale = 1
		player.enable()
	else:
		blur.show()
		pause_menu.show()
		resume_button.disabled = false
		resume_button.grab_focus()
		menu_button.disabled = false
		Engine.time_scale = 0
		player.disable()
	paused = !paused

func end() -> void:
	blur.show()
	end_menu.show()
	end_text.text = "Final Score: " + str(score)
	menu_end_button.disabled = false
	menu_end_button.grab_focus()
	quit_button.disabled = false
	Engine.time_scale = 0
	player.disable()


func _on_resume_pressed() -> void:
	blur.hide()
	pause_menu.hide()
	resume_button.disabled = true
	menu_button.disabled = true
	Engine.time_scale = 1
	paused = false
	player.enable()


func _on_menu_pressed() -> void:
	Engine.time_scale = 1
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_quit_pressed() -> void:
	print("Quitting...")
	get_tree().quit()
