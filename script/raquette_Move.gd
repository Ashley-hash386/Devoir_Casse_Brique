extends CharacterBody2D
@export var speed: float = 650
@export var balle_scene = preload("res://scene/balle.tscn") 
@onready var start_balle = $Marker2D

func _process(delta: float) -> void :
	move_and_slide()
	pass
		
func _input(event: InputEvent) -> void:
	if event.is_action("move_right"):
		if event.is_pressed():
			velocity.x = speed
		else : velocity.x = 0
			
	elif event.is_action("move_left"):
		if event.is_pressed():
			velocity.x = -speed
		else : velocity.x = 0
	
	if event.is_action_pressed("ball"):
		var balle_instance = balle_scene.instantiate()
		balle_instance.global_position = self.global_position
		
		
	

		
		
		
	
