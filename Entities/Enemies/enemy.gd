class_name Enemy extends Node2D

const my_scene: PackedScene = preload("res://Entities/Enemies/Enemy.tscn")


var health: int
var speed: float
var label: String
var pos: Array
var ACCELERATION := 0.1

static func new_enemy(name: String, speed := 2, health := 100, pos := [0,0]) -> Enemy:
	var new_enemy: Enemy = my_scene.instantiate()
	new_enemy.health = health
	new_enemy.speed = speed
	new_enemy.label = name
	var label_node = new_enemy.get_node("Label")
	label_node.text = name
	new_enemy.global_position.x = pos[0]
	new_enemy.global_position.y = pos[1]
	return new_enemy

func _physics_process(delta: float) -> void:
	speed += ACCELERATION
	var viewport_size = get_viewport().get_visible_rect().size
	global_position.y += speed
	if global_position.y > viewport_size.y:
		get_tree().change_scene_to_file("res://Levels/EndScreen.tscn")
