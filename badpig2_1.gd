extends CharacterBody2D

var step_size: float = 64.0  # Size of each step, should match grid cell size
var move_count = 0  # Track the number of moves made by the pig

func move_pig():
	# Determine the direction of movement based on the move count
	var direction = Vector2.ZERO
	if move_count < 3:
		direction = Vector2.UP  # Move up for the first three moves
	else:
		direction = Vector2.DOWN  # Move down for the next three moves

	var target_position = position + direction * step_size
	position = target_position
	print("Pig1 moved to: ", position)

	# Check if the game should change to the same scene based on the conditions
	if should_restart_scene():
		get_tree().reload_current_scene()

	move_count += 1  # Increment the move count
	if move_count == 6:
		move_count = 0  # Reset move count after six moves

func should_restart_scene() -> bool:
	# Get the position of Egg2_2 and Egg2_1
	var egg2_2 = get_node("../Egg2_2")  # Update the path based on your scene structure
	var egg2_1 = get_node("../Egg2_1")  # Update the path based on your scene structure

	if not egg2_2:
		print("Egg2_2 node not found")
		return false
	
	if not egg2_1:
		print("Egg2_1 node not found")
		return false

	# Check if any of the conditions are met for Egg2_2
	print("Egg2_2 node found")
	if (position == Vector2(0, 0) and egg2_2.position == Vector2(768, 320)) or\
	   (position == Vector2(0, -64) and egg2_2.position == Vector2(768, 256)) or\
	   (position == Vector2(0, -128) and egg2_2.position == Vector2(768, 192)) or\
	   (position == Vector2(0, -192) and egg2_2.position == Vector2(768, 128)):
		return true

	# Check if any of the conditions are met for Egg2_1
	print("Egg2_1 node found")
	if (position == Vector2(0, 0) and egg2_1.position == Vector2(128, 64)) or\
	   (position == Vector2(0, -64) and egg2_1.position == Vector2(128, 0)) or\
	   (position == Vector2(0, -128) and egg2_1.position == Vector2(128, -64)) or\
	   (position == Vector2(0, -192) and egg2_1.position == Vector2(128, -128)):
		return true

	return false
