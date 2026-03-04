extends Node2D
class_name Bullet

@export var speed := 1000.0

var move_direction: Vector2
var damage: float = 1

var equipped_bullet: BulletData

@onready var bullet_sprite: AnimatedSprite2D = $BulletSprite

func _process(delta: float) -> void:
	if move_direction == Vector2.ZERO:
		return
		
	position += move_direction * speed * delta
	
func setup(bullet_data : BulletData) -> void:
	equipped_bullet = bullet_data
	bullet_sprite.texture = bullet_data.bullet_sprite
	bullet_sprite.modulate = bullet_data.bullet_color

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Enemy:
		var enemy := body as Enemy
		enemy.health_component.take_damage(damage)
	queue_free()

### cambiar tipo de bala de sprite2d a node2d como single bullet

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
