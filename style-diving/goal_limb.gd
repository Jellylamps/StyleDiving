extends CharacterBody3D

@onready var mesh = $MeshInstance3D
@onready var good = $Good

func _ready() -> void:
	red()

func red() -> void:
	mesh.show()
	good.hide()

func green() -> void:
	mesh.hide()
	good.show()
