extends Node
class_name HealthComponent

signal on_defeated
signal on_damaged

@export var max_health := 5
@onready var invincibility_timer: Timer = $"../InvincibilityTimer"
@onready var collision_shape_2d: CollisionShape2D = $"../CollisionShape2D"

var current_health: float
var is_invulnerable = false

func _ready() -> void:
	current_health = max_health

func take_damage(value: float) -> void:
	if is_invulnerable:
		return
		
	if current_health <= 0:
		return
		
	current_health -= value
	on_damaged.emit()
	
	if current_health > 0:
		start_invincibility()
	
	if current_health <= 0:
		current_health = 0
		on_defeated.emit()

func start_invincibility():
	if invincibility_timer:
		is_invulnerable = true
		invincibility_timer.start()
		collision_shape_2d.set_deferred("disabled", true)


func _on_invincibility_timer_timeout() -> void:
	is_invulnerable = false
	collision_shape_2d.set_deferred("disabled", false)
