extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		Transitionscreen.transition()
		await Transitionscreen.on_transition_finished
		var scene = load("res://endscene.tscn")
		get_tree().change_scene_to_packed.call_deferred(scene)
			
