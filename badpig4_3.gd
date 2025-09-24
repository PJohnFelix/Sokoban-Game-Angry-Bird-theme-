extends CharacterBody2D

var step_size: float = 64.0  # Size of each step, should match grid cell size
var move_count = 0  # Track the number of moves made by the pig

# Define the directions for the pig to move
var directions = [
	Vector2.LEFT,   # Move left
	Vector2.LEFT,   # Move left
	Vector2.LEFT,   # Move left
	Vector2.LEFT,   # Move left
	Vector2.LEFT,   # Move left
	Vector2.UP,     # Move up
	Vector2.RIGHT,  # Move right
	Vector2.RIGHT,  # Move right
	Vector2.RIGHT,  # Move right again
	Vector2.RIGHT,  # Move right again
	Vector2.RIGHT,  # Move right
	Vector2.DOWN    # Move down
]

func move_pig():
	# Determine the direction of movement based on the move count
	var direction = directions[move_count % directions.size()]
	var target_position = position + direction * step_size
	position = target_position

	# Check if the game should restart
	if should_restart_scene():
		get_tree().reload_current_scene()

	move_count += 1  # Increment the move count
	if move_count == directions.size():
		move_count = 0  # Reset move count after completing the cycle

func should_restart_scene() -> bool:
	var egg4_1 = get_node("../Egg4_1")

	# Check conditions for Pig4_3 and Egg4_1 positions
	if (position == Vector2(0, 0) and egg4_1.position == Vector2(-640, -128)) or \
	   (position == Vector2(-64, 0) and egg4_1.position == Vector2(-704, -128)) or \
	   (position == Vector2(-128, 0) and egg4_1.position == Vector2(-768, -128)) or \
	   (position == Vector2(-192, 0) and egg4_1.position == Vector2(-832, -128)) or \
	   (position == Vector2(-256, 0) and egg4_1.position == Vector2(-896, -128)) or \
	   (position == Vector2(-320, 0) and egg4_1.position == Vector2(-960, -128)) or \
	   (position == Vector2(-320, -64) and egg4_1.position == Vector2(-960, -192)) or \
	   (position == Vector2(-256, -64) and egg4_1.position == Vector2(-896, -192)) or \
	   (position == Vector2(-192, -64) and egg4_1.position == Vector2(-832, -192)) or \
	   (position == Vector2(-128, -64) and egg4_1.position == Vector2(-768, -192)) or \
	   (position == Vector2(-64, -64) and egg4_1.position == Vector2(-704, -192)) or \
	   (position == Vector2(0, -64) and egg4_1.position == Vector2(-640, -192)):
		return true

	return false
