class_name ElasticScaleComponent
extends Node

@export var target_scale: Vector2 = Vector2(1.3, 1.3)
@export var duration: float = 0.8

@onready var target: Area2D = get_parent() as Area2D

func _ready() -> void:
	var initial_scale = target.scale
	
	var tween = create_tween().set_loops()
	
	tween.tween_property(target, "scale", target_scale, duration)\
		.set_trans(Tween.TRANS_ELASTIC)\
		.set_ease(Tween.EASE_OUT)
	
	tween.tween_property(target, "scale", initial_scale, duration * 0.5)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)