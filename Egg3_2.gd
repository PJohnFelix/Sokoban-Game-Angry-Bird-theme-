extends CharacterBody2D

var step_size = 64
var egg1: Node2D  # Reference to Egg3_1
var egg3: Node2D  # Reference to Egg3_3
var target_positions = [Vector2(-448, 384), Vector2(1024, 192)]  # Target positions for both eggs

var game_over_scene: PackedScene

func _ready():
	#print("Egg3_2 initial position: ", position)

	# Find Egg3_1 and Egg3_3 in the scene
	egg1 = get_node("../Egg3_1")  # Adjust the path based on your scene structure
	egg3 = get_node("../Egg3_3")  # Adjust the path based on your scene structure

	

@warning_ignore("unused_parameter")
func _process(delta):
	#print("Egg3_2 current position: ", position)
	if is_at_target_position():
		game_over()

func move_egg(direction: Vector2) -> bool:
	var move_vector = direction * step_size
	var collision = move_and_collide(move_vector)

	if collision:
		var collider = collision.get_collider()
		if collider.is_in_group("obstacles"):
			print("Egg3_2 blocked by obstacle.")
			return false

	position += move_vector
	#print("Egg3_2 moved to: ", position)
	return true

func is_at_target_position() -> bool:
	# Check for specific conditions:
	# [Egg3_2 at (-448, 384) and Egg3_3 at (1024, 192)]
	# or [Egg3_2 at (1024, 192) and Egg3_3 at (-448, 384)]
	if (position == Vector2(-448, 384) and egg3.position == Vector2(1024, 192)) or \
	   (position == Vector2(1024, 192) and egg3.position == Vector2(-448, 384)):
		return true
	return false

func game_over():
	print("Game Over! Egg3_2 and Egg3_3 reached target positions!")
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
