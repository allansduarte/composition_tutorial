class_name CollectableComponent
extends Node

@onready var target: Area2D = get_parent() as Area2D

func _on_star_with_composition_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		_collect()

func _collect() -> void:
	print("Estrela coletada!")
	target.queue_free()
