extends Node2D

var move_distance = 32  # Adjust based on your grid size

var angry_bird
var egg
var bad_pig

func _ready():
	angry_bird = get_node("AngryBird")
	egg = get_node("Egg")
	bad_pig = get_node("badpig")

func _process(delta):
	if Input.is_action_just_pressed("ui_right"):
		move_angry_bird(Vector2(1, 0))
	elif Input.is_action_just_pressed("ui_left"):
		move_angry_bird(Vector2(-1, 0))
	elif Input.is_action_just_pressed("ui_down"):
		move_angry_bird(Vector2(0, 1))
	elif Input.is_action_just_pressed("ui_up"):
		move_angry_bird(Vector2(0, -1))

func move_angry_bird(direction: Vector2):
	var new_position = angry_bird.position + direction * move_distance
	angry_bird.position = new_position
	move_bad_pig_towards_egg()

func move_bad_pig_towards_egg():
	var direction = (egg.position - bad_pig.position).normalized()
	var move_step = direction * move_distance
	bad_pig.move_and_slide(move_step)
