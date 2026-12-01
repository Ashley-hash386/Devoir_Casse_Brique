extends StaticBody2D
class_name brique

func durability():
	GameManager.addPoints(100)
	if $Sprite2D.visible:
		$CollisionShape2D.disabled = false
	else :
		$CollisionShape2D.disabled = true
	
	await get_tree().create_timer(0.1).timeout
	queue_free()
