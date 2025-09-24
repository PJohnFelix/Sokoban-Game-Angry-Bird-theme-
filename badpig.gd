extends CharacterBody2D

var step_size: float = 64.0  # Size of each step, should match grid cell size
var egg: Node2D
var move_count = 0  # Track the number of moves made by the pig
var scene_path = "res://scenes/node_2d.tscn"  # Path to the scene for restarting

func _ready():
	# Find the egg node in the current scene
	egg = get_node("../Egg")  # Adjust path to match the structure
	print("Egg in Pig: ", egg)

func _process(delta):
	# Check if the pig and egg are in the specified positions to restart the scene
	if check_positions_to_restart():
		print("Pig and Egg in restart positions, restarting the scene...")
		restart_scene()

func move_pig():
	# Determine the direction of movement based on the move count
	var direction = Vector2.ZERO
	if move_count < 3:
		direction = Vector2.UP  # Move up for the first three moves
	else:
		direction = Vector2.DOWN  # Move down for the next three moves

	var target_position = position + direction * step_size
	position = target_position
	print("Current Pig Position: ", position)

	move_count += 1  # Increment the move count
	if move_count == 6:
		move_count = 0  # Reset move count after six moves

func check_positions_to_restart() -> bool:
	# Define the conditions for restarting the scene
	var pig_positions = [Vector2(0, -192), Vector2(0, -128), Vector2(0, -64), Vector2(0, 0)]
	var egg_positions = [Vector2(576, -124), Vector2(572, -64), Vector2(576, 0), Vector2(576, 64)]

	for i in range(pig_positions.size()):
		if position == pig_positions[i] and egg.position == egg_positions[i]:
			return true
	return false

func restart_scene():
	# Reload the current scene
	var current_scene = get_tree().current_scene
	get_tree().reload_current_scene()  # This reloads the active scene
	print("Scene restarted.")
