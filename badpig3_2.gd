extends CharacterBody2D

var step_size: float = 64.0  # Size of each step, should match grid cell size
var move_count = 0  # Track the number of moves made by the pig

func move_pig():
	# Determine the direction of movement based on the move count
	var direction = Vector2.ZERO
	if move_count < 3:
		direction = Vector2.RIGHT  # Move right for the first three moves
	else:
		direction = Vector2.LEFT   # Move left for the next three moves

	var target_position = position + direction * step_size
	position = target_position

	# Check if the game should restart
	if should_restart_scene():
		get_tree().reload_current_scene()

	move_count += 1  # Increment the move count
	if move_count == 6:
		move_count = 0  # Reset move count after six moves

func should_restart_scene() -> bool:
	var egg3_1 = get_node("../Egg3_1")
	var egg3_2 = get_node("../Egg3_2")
	var egg3_3 = get_node("../Egg3_3")

	# Check conditions for Egg3_1
	if (position == Vector2(0, 0) and egg3_1.position == Vector2(-192, -192)) or\
	   (position == Vector2(64, 0) and egg3_1.position == Vector2(-128, -192)) or\
	   (position == Vector2(128, 0) and egg3_1.position == Vector2(-64, -192)) or\
	   (position == Vector2(192, 0) and egg3_1.position == Vector2(0, -192))or\
		

	# Check conditions for Egg3_2
	   (position == Vector2(0, 0) and egg3_2.position == Vector2(-704, 64)) or\
	   (position == Vector2(64, 0) and egg3_2.position == Vector2(-640, 64)) or\
	   (position == Vector2(128, 0) and egg3_2.position == Vector2(-576, 64)) or\
	   (position == Vector2(192, 0) and egg3_2.position == Vector2(-512, 64))or\
		

	# Check conditions for Egg3_3
	   (position == Vector2(0, 0) and egg3_3.position == Vector2(-576, -256)) or\
	   (position == Vector2(64, 0) and egg3_3.position == Vector2(-512, -256)) or\
	   (position == Vector2(128, 0) and egg3_3.position == Vector2(-448, -256)) or\
	   (position == Vector2(192, 0) and egg3_3.position == Vector2(-384, -256)):
		return true

	return false
