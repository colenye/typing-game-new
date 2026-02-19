class_name EndScreen
extends Node2D

static var score = 0


func _physics_process(delta: float) -> void:
	if $Label:
		$Label.text = str(score)
