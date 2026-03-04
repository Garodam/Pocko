extends CharacterBody2D
class_name Player

@export var speed := 300.0
@onready var animation_tree : AnimationTree = $AnimationTree
@onready var health_component: HealthComponent = $HealthComponent


var bullet_type = BulletFactory.SHURIKEN_BULLET

var direction : Vector2 = Vector2.DOWN
var can_move := true
var projDirection : Vector2 = Vector2.DOWN

@export var fireDelay : float = 0.2
@onready var fireDelayTimer := $FireDelay

func _ready() -> void:
	animation_tree.active = true

func _process(delta: float) -> void:
	update_animation_parameters()
	
	if not can_move:
		return

	if Input.is_action_pressed("shoot") and fireDelayTimer.is_stopped():
		fireDelayTimer.start(fireDelay)
		shootB(bullet_type)
		
	if Input.is_action_just_pressed("test"):
		if bullet_type == BulletFactory.SHURIKEN_BULLET:
			bullet_type = BulletFactory.SPIN_BULLET
		elif bullet_type == BulletFactory.SPIN_BULLET:
			bullet_type = BulletFactory.SHURIKEN_BULLET	
		
	
func shootB(bullet_type):
	fireDelayTimer.start(fireDelay)
	var new_bullet = BulletFactory.create_bullet(bullet_type)
	new_bullet.global_position = global_position
	new_bullet.move_direction = projDirection
	add_sibling(new_bullet)
	
	
func _physics_process(delta):
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down").normalized()

	if can_move && direction:
		velocity = direction * speed
		projDirection = direction
	else:
		velocity = Vector2.ZERO
		
	move_and_slide()

	
func update_animation_parameters():
	if(velocity == Vector2.ZERO):
		animation_tree["parameters/conditions/idle"] = true
		animation_tree["parameters/conditions/is_moving"] = false
	else:
		animation_tree["parameters/conditions/idle"] = false
		animation_tree["parameters/conditions/is_moving"] = true
		
	if(direction != Vector2.ZERO):
		animation_tree["parameters/Idle/blend_position"] = direction
		animation_tree["parameters/Run/blend_position"] = direction
			

func _on_health_component_on_damaged() -> void:
	pass


func _on_health_component_on_defeated() -> void:
	can_move = false
