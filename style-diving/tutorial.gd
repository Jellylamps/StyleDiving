extends Control

@onready var whoosh = $Whoosh

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Back.grab_focus()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_pressed() -> void:
	whoosh.play()
	await get_tree().create_timer(0.4).timeout
	get_tree().change_scene_to_file("res://main_menu.tscn")
