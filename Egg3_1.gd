extends CharacterBody2D

var step_size = 64
var label: Label
var egg2: Node2D  # Reference to Egg2_2
var egg3: Node2D  # Reference to Egg3_2
var next_scene_path = "res://scenes/Node_2d4.tscn" 
var target_positions = [Vector2(-192, 384), Vector2(576, 192)]  # Target positions for both eggs

var game_over_scene: PackedScene

func _ready():
	#print("Egg3_1 initial position: ", position)

	# Find Egg2_2 in the scene
	egg2 = get_node("../Egg3_2")  # Adjust the path based on your scene structure
	egg3 = get_node("../Egg3_3")

	# Attempt to load the game-over scene
	

@warning_ignore("unused_parameter")
func _process(delta):
	#print("Egg3_1 current position: ", position)
	if is_at_target_position():
		game_over()

func move_egg(direction: Vector2) -> bool:
	var move_vector = direction * step_size
	var collision = move_and_collide(move_vector)

	if collision:
		var collider = collision.get_collider()
		if collider.is_in_group("obstacles"):
			print("Egg3_1 blocked by obstacle.")
			return false

	position += move_vector
	print("Egg3_1 : ", position)
	return true

func is_at_target_position() -> bool:
	# Check for specific conditions:
	# [Egg2_1 at (-192, 384) and Egg2_2 at (576, 192)]
	# or [Egg2_1 at (576, 192) and Egg2_2 at (-192, 384)]
	if (position == Vector2(0, -384) and egg2.position == Vector2(256, -64) and egg3.position == Vector2(256, -256)) or \
	   (position == Vector2(768, -384) and egg2.position == Vector2(128, 64) and egg3.position == Vector2(384, -384)) or \
	   (position == Vector2(640, -192) and egg2.position == Vector2(256, -64) and egg3.position == Vector2(-384, -448)) or \
	   (position == Vector2(0, -384) and egg2.position == Vector2(128, 64) and egg3.position == Vector2(384, -384)) or \
	   (position == Vector2(768, -320) and egg2.position == Vector2(-152, -128) and egg3.position == Vector2(256, -256)) or \
		(position == Vector2(768, -320) and egg2.position == Vector2(-512, -128) and egg3.position == Vector2(256, -256)) or \
	   (position == Vector2(640, -192) and egg2.position == Vector2(-512, -128) and egg3.position == Vector2(383, -383)):
		return true
	return false

func game_over():
	print("Game Over! Egg3_1 and Egg3_2 and Egg3_3 reached target positions!")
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
			
			else:
				print("Error: Restart button not found in the new scene!")
		else:
			print("Error: New scene could not be instantiated.")
	else:
		print("Need to load the game scene!  GAME OVER")
	if label != null:
		label.text = "Level 2"
		label.visible = true  # Make the label visible
	await get_tree().create_timer(1.0).timeout
	
	get_tree().change_scene_to_file(next_scene_path)  # Correct way to change scenes

