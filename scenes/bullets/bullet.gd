extends Node2D
class_name Bulleta

@export var speed := 1000.0

var move_direction: Vector2
var damage: float = 1

func _ready() -> void:
	var notifier = VisibleOnScreenNotifier2D.new()
	notifier.connect("screen_exited", _on_visible_on_screen_notifier_2d_screen_exited)
	add_child(notifier)
	
func _process(delta: float) -> void:
	if move_direction == Vector2.ZERO:
		return
		
	position += move_direction * speed * delta
	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
