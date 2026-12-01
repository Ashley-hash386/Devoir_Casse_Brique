class_name balle
extends CharacterBody2D

@export var speed : float = 600
var direction:  Vector2


func _ready() -> void:
	
	pass
	
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(direction * speed * delta)
	if collision:
		direction = direction.bounce(collision.get_normal())
		if collision.get_collider().has_method("durability"):
			collision.get_collider().durability()
		

func _get_random_direction() -> Vector2:
	var new_direction = Vector2()
	new_direction.x = [1, -1].pick_random()
	new_direction.y = randf_range(-1, 1)
	return new_direction.normalized()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ball"):
		direction = _get_random_direction()
		
func respawn():
	self.global_position = $raquette/Marker2D.global_position
	pass

func _on_body_entrered(body):
	if body.name == "balle":
		body.respawn()
		
