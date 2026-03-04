extends Bulleta

func _ready():
	rotate(-PI/2)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Enemy:
		var enemy := body as Enemy
		enemy.health_component.take_damage(1)
	queue_free()
