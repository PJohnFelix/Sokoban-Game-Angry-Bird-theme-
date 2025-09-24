extends Node2D

var egg: Node2D  # Reference to the egg
var step_size = 64  # Step size for proximity check

func _ready():
	# Find the egg node in the current scene
	egg = get_node("../Egg")  # Adjust the path based on your scene structure
	if egg:
		print("Egg found at position: ", egg.position)

func _process(delta):
	if egg and is_egg_at_nest():
		game_over()

# Function to check if the egg is at the nest
func is_egg_at_nest() -> bool:
	return position.distance_to(egg.position) < step_size / 2

# Function to handle game-over logic when the egg reaches the nest
func game_over():
	print("Egg has reached the nest! Game Over!")
	# Trigger any game-over actions, like switching to a new scene or showing a win message
	
