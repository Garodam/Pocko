extends CharacterBody2D
class_name Enemy

@onready var health_component: HealthComponent = $HealthComponent
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D

var speed = 100
var player : Node2D = null

func _ready() -> void:
	player = get_parent().get_node("Player")
	animation.play("walk_down")
	
func _process(delta: float) -> void:
	if VisibleOnScreenEnabler2D:
		var direction = (player.position - position).normalized()
		velocity = direction * speed
		move_and_slide()
		if velocity.x >0:
			if velocity.y > -50 && velocity.y < 50:
				animation.play("walk_right")
			if velocity.y <-50:
				animation.play("walk_up")
			if velocity.y >50:
				animation.play("walk_down")
		elif velocity.x <0:
			if velocity.y > -50 && velocity.y < 50:
				animation.play("walk_left")
			if velocity.y <-50:
				animation.play("walk_up")
			if velocity.y >50:
				animation.play("walk_down")
				
func _on_health_component_on_damaged() -> void:
	print(health_component.current_health)


func _on_health_component_on_defeated() -> void:
	speed = 0
	animation.play("death")
	collision_shape_2d.set_deferred("disabled", true)
	await animation.animation_finished
	queue_free()
	


func _on_area_2d_body_entered(player: Player) -> void:
	if health_component.current_health !=0:
		player.health_component.take_damage(1)
		print(player.health_component.current_health)
