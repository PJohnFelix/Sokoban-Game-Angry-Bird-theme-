extends Area2D

func _ready():
	# Add an Area2D to check for overlap with the egg
	var collision_shape = CollisionShape2D.new()
	collision_shape.shape = RectangleShape2D.new()  # Adjust shape as needed
	add_child(collision_shape)

func _process(delta):
	# Get the egg node
	var egg = get_node("../Egg")  # Adjust path to match the structure

	# Check if the egg is in the same position as the nest
	if egg and position == egg.position:
		print("Egg placed in the nest. Game Over!")
		_game_over()

func _game_over():
	# Implement your game-over logic here
	get_tree().paused = true  # Pause the game
	# Optionally, display a game-over screen or reload the scene
