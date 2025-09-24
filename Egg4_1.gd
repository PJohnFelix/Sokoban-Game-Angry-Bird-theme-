extends CharacterBody2D

var step_size = 64
var egg2: Node2D  # Reference to Egg4_2
var egg3: Node2D  # Reference to Egg4_3
var target_positions = [Vector2(-192, 384), Vector2(576, 192)]  # Target positions for both eggs

var game_over_scene: PackedScene
var moving_to_target = true  # Flag to determine movement direction

var next_scene_path = "res://scenes/label.tscn"  # Path to the next scene

func _ready():
	# Find Egg4_2 and Egg4_3 in the scene
	egg2 = get_node("../Egg4_2")  # Adjust the path based on your scene structure
	egg3 = get_node("../Egg4_3")
	
	# Find the StaticBody2D nodes 'boom' and 'pit'
	var boom = get_node("../boom")
	var pit = get_node("../pit")
	  # Initially hide the pit

	# Attempt to load the game-over scene
	var scene_path = "res://scenes/GameOverScreen.tscn"  # Update this path as necessary
	game_over_scene = load(scene_path) as PackedScene

	if not game_over_scene:
		print("Error: Failed to load scene at path: ", scene_path)
	else:
		print("Game over scene loaded successfully.")

@warning_ignore("unused_parameter")

func _process(delta):
	print("Egg4_1 current position: ", position)
	
	# Automatically move Egg4_1 between (0, 192) and (-64, 256)
	if position == Vector2(0, 192):
		move_to(Vector2(-64, 256))
	if position == Vector2(-256, 320):
		move_to(Vector2(-640, 64))
	
	# Check Egg4_2's position for special conditions
	check_egg2_position()
	
	# Check if Egg4_1 is at the specific position to change the scene
	if position == Vector2(-576, -192):
		print("Egg4_1 reached target position: (-576, -192)")
		# Delay before changing scenes
		await get_tree().create_timer(1.0).timeout
		# Change the scene
		var result = get_tree().change_scene_to_file(next_scene_path)
		if result != OK:
			print("Error: Failed to change scene to ", next_scene_path)
		else:
			print("Scene changed successfully to ", next_scene_path)
	
	if is_at_target_position():
		game_over()

func move_to(target_position: Vector2):
	# Move Egg4_1 to the target position
	if position != target_position:
		position = target_position

func move_egg(direction: Vector2) -> bool:
	var move_vector = direction * step_size
	var collision = move_and_collide(move_vector)

	if collision:
		var collider = collision.get_collider()
		if collider.is_in_group("obstacles"):
			print("Egg4_1 blocked by obstacle.")
			return false

	position += move_vector
	print("Egg4_1 moved to: ", position)
	return true

func check_egg2_position():
	if egg2.position == Vector2(-320, -320) or egg2.position == Vector2(-832, 128):
		var boom = get_node("../boom")
		if boom:
			boom.queue_free()  # Delete the boom node
			print("'boom' deleted.")
		
		var pit = get_node("../pit")
		if pit:
			pit.show()  # Unhide the pit node
			print("'pit' unhidden.")

func is_at_target_position() -> bool:
	# Check for specific conditions with Egg4_2 and Egg4_3
	if (position == Vector2(0, -384) and egg2.position == Vector2(256, -64) and egg3.position == Vector2(256, -256)) or \
	   (position == Vector2(768, -384) and egg2.position == Vector2(128, 64) and egg3.position == Vector2(384, -384)) or \
	   (position == Vector2(640, -192) and egg2.position == Vector2(256, -64) and egg3.position == Vector2(-384, -448)) or \
	   (position == Vector2(0, -384) and egg2.position == Vector2(128, 64) and egg3.position == Vector2(384, -384)) or \
	   (position == Vector2(768, -320) and egg2.position == Vector2(-152, -128) and egg3.position == Vector2(256, -256)) or \
	   (position == Vector2(640, -192) and egg2.position == Vector2(-512, -128) and egg3.position == Vector2(383, -383)):
		return true
	return false

func game_over():
	print("Game Over! Egg4_1, Egg4_2, and Egg4_3 reached target positions!")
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
