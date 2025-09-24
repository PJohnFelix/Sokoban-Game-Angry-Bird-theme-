extends CharacterBody2D

var step_size = 64
var egg1: Node2D  # Reference to Egg2_1
var target_positions = [Vector2(-192, 384), Vector2(576, 192)]  # Target positions for both eggs
var next_scene_path = "res://scenes/node_2d3.tscn"  # Path to the next scene
var label: Label
var game_over_scene: PackedScene

func _ready():
	#print("Egg2_2 initial position: ", position)

	# Find Egg2_1 in the scene
	egg1 = get_node("../Egg2_1")  # Adjust the path based on your scene structure

	# Attempt to load the game-over scene
	var scene_path = "res://scenes/GameOverScreen.tscn"  # Update this path as necessary
	game_over_scene = load(scene_path) as PackedScene

	if not game_over_scene:
		print("Error: Failed to load scene at path: ", scene_path)
	else:
		print("Game over scene loaded successfully.")

@warning_ignore("unused_parameter")
func _process(delta):
	#print("Egg2_2 current position: ", position)
	if is_at_target_position():
		game_over()

func move_egg(direction: Vector2) -> bool:
	var move_vector = direction * step_size
	var collision = move_and_collide(move_vector)

	if collision:
		var collider = collision.get_collider()
		if collider.is_in_group("obstacles"):
			print("Egg2_2 blocked by obstacle.")
			return false

	position += move_vector
	#print("Egg2_2 moved to: ", position)
	return true

func is_at_target_position() -> bool:
	# Check for specific conditions:
	# [Egg2_2 at (-192, 384) and Egg2_1 at (576, 192)]
	# or [Egg2_2 at (576, 192) and Egg2_1 at (-192, 384)]
	if (position == Vector2(192, 640) and egg1.position == Vector2(384, -64)) or \
	   (position == Vector2(384, -64) and egg1.position == Vector2(192, 640)):
		return true
	return false

func game_over():
	print("Game Over!!!!!!!!!!!!!!!!!!111! Egg2_2 and Egg2_1 reached target positions!")
	if label != null:
		label.text = "Level 1"
		label.visible = true  # Make the label visible
	
	# Wait for 2 seconds before switching scenes
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file(next_scene_path) 
	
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
