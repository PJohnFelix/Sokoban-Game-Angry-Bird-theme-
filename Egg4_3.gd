extends CharacterBody2D

var step_size = 64
var egg1: Node2D  # Reference to Egg4_1
var egg2: Node2D  # Reference to Egg4_2
var target_positions = [Vector2(640, 0), Vector2(960, 320)]  # Target positions for both eggs

var game_over_scene: PackedScene
var box: StaticBody2D  # Reference to the box

func _ready():
	#print("Egg4_3 initial position: ", position)

	# Find Egg4_1, Egg4_2, and the box in the scene
	egg1 = get_node("../Egg4_1")  # Adjust the path based on your scene structure
	egg2 = get_node("../Egg4_2")  # Adjust the path based on your scene structure
	box = get_node("../box")  # Adjust the path based on your scene structure

	# Attempt to load the game-over scene
	var scene_path = "res://scenes/GameOverScreen.tscn"  # Update this path as necessary
	game_over_scene = load(scene_path) as PackedScene

	if not game_over_scene:
		print("Error: Failed to load scene at path: ", scene_path)
	else:
		print("Game over scene loaded successfully.")

@warning_ignore("unused_parameter")
func _process(delta):
	#print("Egg4_3 current position: ", position)
	if is_at_target_position():
		game_over()

	if should_remove_box():
		# Check if box exists and hasn't been freed yet
		if box != null and is_instance_valid(box):
			box.queue_free()  # Safely delete the box node
			box = null  # Set box to null to avoid further operations on it

	# Move Egg4_3 to specific positions
	if position == Vector2(0, 192):
		move_to(Vector2(-64, 256))
	if position == Vector2(-256, 320):
		move_to(Vector2(-640, 64))

func move_egg(direction: Vector2) -> bool:
	var move_vector = direction * step_size
	var collision = move_and_collide(move_vector)

	if collision:
		var collider = collision.get_collider()
		if collider.is_in_group("obstacles"):
			print("Egg4_3 blocked by obstacle.")
			return false

	position += floor(move_vector)
	print("Egg4_3 moved to: ", position)
	return true

func is_at_target_position() -> bool:
	# Check for specific conditions:
	# [Egg4_3 at (640, 0) and Egg4_1 at (960, 320)]
	# or [Egg4_3 at (960, 320) and Egg4_1 at (640, 0)]
	if (position == Vector2(640, 0) and egg1.position == Vector2(960, 320)) or \
	   (position == Vector2(960, 320) and egg1.position == Vector2(640, 0)):
		return true
	return false

func should_remove_box() -> bool:
	# Check if Egg4_3 reaches either target position
	if position == Vector2(-192, -192) or position == Vector2(-704, 256):
		return true
	return false

func move_to(target_position: Vector2):
	position = target_position
	print("Egg4_3 moved to: ", position)

func game_over():
	print("Game Over! Egg4_1 and Egg4_3 reached target positions!")
	if game_over_scene:
		print("Instantiating game over scene...")
		var new_scene = game_over_scene.instantiate()

		if new_scene:
			print("New scene instantiated successfully.")
			
			# Remove the current scene
			var current_scene = get_tree().current_scene
			if current_scene:
				current_scene.queue_free()
				print("Current scene removed.")
			
			# Add the new scene to the root
			get_tree().root.add_child(new_scene)
			print("New scene added to the tree.")

			# Set up RestartButton functionality
			var restart_button = new_scene.get_node("RestartButton")
			if restart_button:
				print("Restart button found, connecting signal...")
				restart_button.pressed.connect(_on_restart_pressed)
			else:
				print("Error: Restart button not found in the new scene!")
		else:
			print("Error: New scene could not be instantiated.")
	else:
		print("Need to load the game scene!  GAME OVER")

func _on_restart_pressed():
	print("Restart button pressed!")
	get_tree().change_scene("res://scenes/MainScene.tscn")  # Update path as necessary
