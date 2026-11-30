extends StaticBody2D
class_name brique

func durability():
	$Sprite2D.visible = false
	$CollisionShape2D.disabled = true
	await get_tree().create_timer(1).timeout
	queue_free()
