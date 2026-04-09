extends CharacterBody2D

   
const SPEED =  450.0
const JUMP_VELOCITY = -400.0
#mcmcmvmvmv

const scorescene = preload("res://scenes/player/scores.tscn")
const icon1 = preload("res://assets/coin.png")

var scores = [
	["clues","0",icon1,Vector2(0,-40)]
]

var score_labels = []

func _ready() -> void:
	for score in scores:
		var score_label = scorescene.instantiate()
		
		score_label.whatitscounting = score[0]
		score_label.val = int(score[1])
		score_label.text = score[1]
		score_label.get_node('TextureRect').texture = score[2]
		score_label.position = score[3]
		
		add_child(score_label)
		score_labels.append(score_label)

func increase_score():
	for label in score_labels:
			label.val += 1
			label.text = str(label.val)
#nmnmmmccc
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
