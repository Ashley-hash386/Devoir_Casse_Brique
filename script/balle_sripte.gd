class_name balle

extends CharacterBody2D
@export var speed : float = 300
@export var move_and_collide = 1

func _physics_process(delta: float) -> void:
	move_and_collide
	pass

func _ready() -> void :
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ball"):
		velocity = Vector2.UP*speed
		
