extends Control

@onready var whoosh = $Whoosh
@onready var move = $Move

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("down") or Input.is_action_just_pressed("up"):
		move.play()

func _on_play_pressed() -> void:
	whoosh.play()
	await get_tree().create_timer(0.4).timeout
	get_tree().change_scene_to_file("res://style_diving.tscn")


func _on_tutorial_pressed() -> void:
	whoosh.play()
	await get_tree().create_timer(0.4).timeout
	get_tree().change_scene_to_file("res://tutorial.tscn")


func _on_quit_pressed() -> void:
	whoosh.play()
	await get_tree().create_timer(0.4).timeout
	get_tree().quit()
