extends Area2D

var speed: float = 100.0  # Adjust speed as needed
var egg: Node2D

func _ready():
	# Find the egg node in the scene tree
	egg = get_tree().get_node("/root/MainScene/Egg")  # Adjust path as necessary

func _process(delta):
	if egg:
		var direction = (egg.position - position).normalized()  # Calculate direction to the egg
		position += direction * speed * delta  # Move the pig towards the egg
