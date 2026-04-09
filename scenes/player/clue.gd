extends Area2D

signal collected

var freeyourself = false

func _process(_delta: float) -> void:
	if freeyourself:
		self.free()

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("collected")
		collected.emit()
		freeyourself = true



	
