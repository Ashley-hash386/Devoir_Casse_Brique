extends StaticBody2D
class_name deadzone
@export var balle_scene = preload("res://scene/balle.tscn")
var collision 


#func _physics_process(delta: float) -> void:
	#if collision is balle:
		#var balle_instance = balle_scene.instantiate()
		#add_child(balle_instance)
		#balle_instance.global_position = $raquette/Marker2D.global_position
		
	#pass
