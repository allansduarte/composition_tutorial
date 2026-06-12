class_name RotatorComponent
extends Node

@export var rotation_speed: float = 2.0
@onready var target: Area2D = get_parent() as Area2D

func _process(delta: float) -> void:
	target.rotation += rotation_speed * delta