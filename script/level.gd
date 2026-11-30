extends Node2D
@export var brique_scene = preload("res://scene/brique.tscn")

var columns = 3
var rows = 11
var margin = 50



func _ready() -> void:
	scenegame()
	
func scenegame():
	for row in rows:
		for col in columns:
			var newBrique = brique_scene.instantiate()
			add_child(newBrique)
			newBrique.position = Vector2(margin +(100 * row), margin + (34 * col))
	
	pass
