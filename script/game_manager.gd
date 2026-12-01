extends Node2D
class_name manager
var score = 0
@onready var point = $CanvasLayer/score

func _ready():
	pass

func add_Points(points):
	score += 100
	point.text = str("score :")
	pass
