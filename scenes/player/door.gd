extends Area2D

var clues = Globals.score_labels

@onready var showreqs = $TakeClues

func _ready() -> void:
	showreqs.visible = false
	

func _on_body_entered(body: Node2D) -> void:
	
	if body is CharacterBody2D:
		if clues[0].val == 3:
			Transitionscreen.transition()
			await Transitionscreen.on_transition_finished
			var scene = load("res://endscene.tscn")
			get_tree().change_scene_to_packed.call_deferred(scene)
		else:
			showreqs.visible = true
			
			
