extends Node

const clue_node = preload("res://scenes/player/clue.tscn")

const clues_at_positions = [
		Vector2(1900, 120),
		Vector2(-1700, 500),
		Vector2(2200, 1400),	
]

var clue_nodes = []

# for door and end

const  door_node = preload("res://scenes/player/door.tscn")
const door_position = Vector2(2890,1085)

func _ready() -> void:
	for clue in clues_at_positions:
		var clue_instance = clue_node.instantiate()
		clue_instance.position = clue
		add_child(clue_instance)
		clue_nodes.append(clue_instance)
	var door_instance = door_node.instantiate()
	door_instance.position = door_position
	add_child(door_instance)
	
		
	_connect_signals()	
func _connect_signals():
	for clue in clue_nodes:
		clue.collected.connect(_collect_clue)

func _collect_clue():
	$Player.increase_score()
	

		
