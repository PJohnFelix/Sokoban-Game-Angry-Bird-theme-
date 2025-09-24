extends CharacterBody2D

var step_size: float = 64.0  # Size of each step, should match grid cell size
var move_count = 0  # Track the number of moves made by the pig

func move_pig():
	# Determine the direction of movement based on the move count
	var direction = Vector2.ZERO
	if move_count < 3:
		direction = Vector2.LEFT  # Move left for the first three moves
	else:
		direction = Vector2.RIGHT  # Move right for the next three moves

	var target_position = position + direction * step_size
	position = target_position
	print("Pig2 moved to: ", position)

	# Check if the game should change to the same scene based on the conditions
	if should_restart_scene():
		get_tree().reload_current_scene()

	move_count += 1  # Increment the move count
	if move_count == 6:
		move_count = 0  # Reset move count after six moves

func should_restart_scene() -> bool:
	# Get the position of Egg2_2
	var egg2_2 = get_node("../Egg2_2")  # Update the path based on your scene structure
	if not egg2_2:
		print("Egg2_2 node not found")
		return false

	# Check if any of the conditions are met
	if (position == Vector2(0, 0) and egg2_2.position == Vector2(256, 448)) or\
	   (position == Vector2(-64, 0) and egg2_2.position == Vector2(192, 448)) or\
	   (position == Vector2(-128, 0) and egg2_2.position == Vector2(128, 448)) or\
	   (position == Vector2(-192, 0) and egg2_2.position == Vector2(64, 448)):
		return true

	return false
