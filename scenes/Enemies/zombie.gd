extends CharacterBody2D
class_name Zombie

var speed = 100
var player : Node2D = null
@onready var sprite = $Sprite2D

@onready var health_component: HealthComponentZ = $HealthComponentZ
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D


func _ready():
	player = get_parent().get_node("Player")

func _process(delta: float) -> void:
	if VisibleOnScreenEnabler2D:
		var direction = (player.position - position).normalized()
		velocity = direction * speed
		move_and_slide()

func _on_health_component_zombie_on_damaged() -> void:
	print(health_component.current_health)


func _on_health_component_zombie_on_defeated() -> void:
	collision_shape_2d.set_deferred("disabled", true)
	queue_free()
