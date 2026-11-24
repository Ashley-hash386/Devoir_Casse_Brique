extends CharacterBody2D
@export var speed: float = 300
@export var balle_scene : PackedScene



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
		
	

		
		
		
	
