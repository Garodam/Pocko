extends Bulleta

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Enemy:
		var enemy := body as Enemy
		enemy.health_component.take_damage(damage)
	queue_free()
