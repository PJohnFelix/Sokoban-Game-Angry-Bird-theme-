extends CharacterBody2D

var step_size: float = 64.0  # Size of each step, should match grid cell size
var move_count = 0  # Track the number of moves made by the pig

func move_pig():
	# Define a list of directions for the pig to move in cycle
	var directions = [
		Vector2.LEFT,   # Move left
		Vector2.UP,     # Move up
		Vector2.RIGHT,  # Move right
		Vector2.RIGHT,
		Vector2.RIGHT,		
		Vector2.RIGHT,  # Move right again
		Vector2.DOWN,   # Move down
		Vector2.LEFT,   
		Vector2.LEFT,
		Vector2.LEFT    # Move left
	]

	# Get the current direction from the list based on the move count
	var direction = directions[move_count % directions.size()]
	
	# Calculate the new target position based on the direction
	var target_position = position + direction * step_size
	position = target_position  # Update pig's position
	print("Pig3_1 : ", target_position)

	# Increment move count and reset after completing the cycle
	move_count += 1
	if move_count == directions.size():
		move_count = 0  # Reset move count after completing the cycle

	# Check if the game should restart
	if should_restart_scene():
		get_tree().reload_current_scene()

func should_restart_scene() -> bool:
	var egg3_1 = get_node("../Egg3_1")
	var egg3_2 = get_node("../Egg3_2")
	var egg3_3 = get_node("../Egg3_3")

	# Check conditions for Egg3_1
	if (position == Vector2(0, 0) and egg3_1.position == Vector2(320, -128)) or\
	   (position == Vector2(-64, 0) and egg3_1.position == Vector2(256, -128)) or\
	   (position == Vector2(-64, -64) and egg3_1.position == Vector2(256, -192)) or\
	   (position == Vector2(0, -64) and egg3_1.position == Vector2(320, -192)) or\
	   (position == Vector2(64, -64) and egg3_1.position == Vector2(384, -192)) or\
	   (position == Vector2(128, -64) and egg3_1.position == Vector2(448, -192)) or\
	   (position == Vector2(192, -64) and egg3_1.position == Vector2(512, -192)) or\
	   (position == Vector2(192, 0) and egg3_1.position == Vector2(512, -128)) or\
	   (position == Vector2(128, 0) and egg3_1.position == Vector2(448, -128)) or\
	   (position == Vector2(64, 0) and egg3_1.position == Vector2(384, -128))or\
		

	# Check conditions for Egg3_2
	   (position == Vector2(0, 0) and egg3_2.position == Vector2(-192, 128)) or\
	   (position == Vector2(-64, 0) and egg3_2.position == Vector2(-256, 128)) or\
	   (position == Vector2(-64, -64) and egg3_2.position == Vector2(-256, 64)) or\
	   (position == Vector2(0, -64) and egg3_2.position == Vector2(-192, 64)) or\
	   (position == Vector2(64, -64) and egg3_2.position == Vector2(-128, 64)) or\
		(position == Vector2(128, -64) and egg3_2.position == Vector2(-64, 64)) or\
	   (position == Vector2(192, -64) and egg3_2.position == Vector2(0, 64)) or\
	   (position == Vector2(192, 0) and egg3_2.position == Vector2(0, 128)) or\
	   (position == Vector2(128, 0) and egg3_2.position == Vector2(-64, 128)) or\
	   (position == Vector2(64, 0) and egg3_2.position == Vector2(-128, 128))or\
		

	# Check conditions for Egg3_3
	   (position == Vector2(0, 0) and egg3_3.position == Vector2(-64, -192)) or\
	  (position == Vector2(-64, 0) and egg3_3.position == Vector2(-128, -192)) or\
	   (position == Vector2(-64, -64) and egg3_3.position == Vector2(-128, -256)) or\
	   (position == Vector2(0, -64) and egg3_3.position == Vector2(-64, -256)) or\
	   (position == Vector2(64, -64) and egg3_3.position == Vector2(0, -256)) or\
	   (position == Vector2(128, -64) and egg3_3.position == Vector2(64, -256)) or\
	   (position == Vector2(192, -64) and egg3_3.position == Vector2(128, -256)) or\
	   (position == Vector2(192, 0) and egg3_3.position == Vector2(128, -192)) or\
	   (position == Vector2(128, 0) and egg3_3.position == Vector2(64, -192)) or\
	   (position == Vector2(64, 0) and egg3_3.position == Vector2(0, -192)):
		return true

	return false
