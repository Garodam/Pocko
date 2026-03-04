extends Node

const SHURIKEN_BULLET = "shuriken_bullet"
const SPIN_BULLET = "spin_bullet"

const bullet_map = {
	SHURIKEN_BULLET : preload("res://scenes/bullets/shuriken/ShurikenBullet.tscn"),
	SPIN_BULLET : preload("res://scenes/bullets/spinny/SpinBullet.tscn")
}

func create_bullet(bullet_type: String)-> Bulleta:
	return bullet_map[bullet_type].instantiate()
