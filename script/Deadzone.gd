extends Area2D
@export var balle_scene = "res://scene/balle.tscn"


func _on_body_entered(body):
	if body.name == "balle":
		var balle_instance = balle_scene.instantiation()
		balle_instance.global_position = $raquette/respawn.global_position
		
		body.respawn()
		print("again")
	
	
