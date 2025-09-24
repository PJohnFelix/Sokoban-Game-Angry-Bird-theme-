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

	# Check if the game should restart
	if should_restart_scene():
		get_tree().reload_current_scene()

	move_count += 1  # Increment the move count
	if move_count == 6:
		move_count = 0  # Reset move count after six moves

func should_restart_scene() -> bool:
	var egg4_3 = get_node("../Egg4_3")
	var egg4_1 = get_node("../Egg4_1")

	# Check conditions for Pig4_2 and Egg4_3 positions
	if (position == Vector2(0, 0) and egg4_3.position == Vector2(-320, 320)) or \
	   (position == Vector2(0, -64) and egg4_3.position == Vector2(-320, 256)) or \
	   (position == Vector2(0, -128) and egg4_3.position == Vector2(-320, 192)) or \
	   (position == Vector2(0, -192) and egg4_3.position == Vector2(-320, 128)):
		return true

	# Check conditions for Pig4_2 and Egg4_1 positions
	if (position == Vector2(0, 0) and egg4_1.position == Vector2(-576, 320)) or \
	   (position == Vector2(0, -64) and egg4_1.position == Vector2(-576, 256)) or \
	   (position == Vector2(0, -128) and egg4_1.position == Vector2(-576, 192)) or \
	   (position == Vector2(0, -192) and egg4_1.position == Vector2(-576, 128)):
		return true

	return false
