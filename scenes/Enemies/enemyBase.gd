extends CharacterBody2D
class_name EnemyBase

@onready var health_component: HealthComponent = $HealthComponent
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D


func _on_health_component_on_damaged() -> void:
	print(health_component.current_health)

func _on_health_component_on_defeated() -> void:
	collision_shape_2d.set_deferred("disabled", true)
	queue_free()
