extends CharacterBody2D

var step_size = 64
var target_position = Vector2(832, -64)
var next_scene_path = "res://scenes/node_2d2.tscn"  # Path to the next scene
var label: Label  # Reference to the label

func _ready():
	# Find the label in the scene
	label = get_node("Label")  # Adjust path if necessary
	
	if label == null:
		print("Label node not found!")
	else:
		label.visible = false  # Start with the label hidden
	
	print("Egg initial position: ", position)

@warning_ignore("unused_parameter")
func _process(delta):
	# Always print the current position of the egg
	#print("Egg current position: ", position)

	# Check if the egg has reached the target position
	if is_at_target_position():
		await display_level_message()  # Show level message

func move_egg(direction: Vector2) -> bool:
	var move_vector = direction * step_size
	var collision = move_and_collide(move_vector)

	if collision:
		var collider = collision.get_collider()
		if collider.is_in_group("obstacles"):
			print("Egg blocked by obstacle.")
			return false

	position += move_vector
	print("Egg moved to: ", position)
	return true

func is_at_target_position() -> bool:
	return position.distance_to(target_position) < step_size

func display_level_message() -> void:
	print("Egg has reached the target position! Moving to the next scene...")
	
	if label != null:
		label.text = "Level 1"
		label.visible = true  # Make the label visible
	
	# Wait for 2 seconds before switching scenes
	await get_tree().create_timer(1.0).timeout
	
	get_tree().change_scene_to_file(next_scene_path)  # Correct way to change scenes
