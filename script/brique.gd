extends StaticBody2D
class_name brique
@onready var score = $"."


func durability():
	if $Sprite2D.visible:
		$CollisionShape2D.disabled = false
	else :
		$CollisionShape2D.disabled = true
	
	GameManager.add_Points(100)
	
	await get_tree().create_timer(0.1).timeout
	queue_free()
