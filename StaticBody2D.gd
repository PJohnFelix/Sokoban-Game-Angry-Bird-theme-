extends CharacterBody2D

var speed: float = 100.0
var egg: Node2D

func _ready():
	egg = get_tree().get_node("/root/MainScene/Egg")  # Adjust path as needed

func _process(delta):
	if egg:
		var direction = (egg.position - position).normalized()
		move_and_slide(direction * speed)
