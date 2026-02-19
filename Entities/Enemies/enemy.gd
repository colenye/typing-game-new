class_name Enemy extends Node2D

const my_scene: PackedScene = preload("res://Entities/Enemies/Enemy.tscn")


var health: int
var speed: float
var label: String
var pos: Array

static func new_enemy(name: String, speed := 50.0, health := 100, pos := [0,0]) -> Enemy:
	var new_enemy: Enemy = my_scene.instantiate()
	new_enemy.health = health
	new_enemy.speed = speed
	new_enemy.label = name
	var label_node = new_enemy.get_node("Label")
	label_node.text = name
	new_enemy.global_position.x = pos[0]
	new_enemy.global_position.y = pos[1]
	return new_enemy
