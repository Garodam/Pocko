extends Node2D
class_name Level0

@onready var player: Player = $Player

func _ready() -> void:
	GameManager.player = player
