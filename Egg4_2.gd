extends CharacterBody2D

var step_size: float = 64.0  # Size of each step, should match grid cell size
var move_count = 0  # Track the number of moves made by the pig
var box2: StaticBody2D  # Reference to the StaticBody2D 'box2'
var boom: StaticBody2D  # Reference to the StaticBody2D 'boom'

func _ready():
	# Initialize references to box2 and boom
	box2 = get_node("/root/Node2D/box2")  # Adjust the path based on your scene structure
	boom = get_node("/root/Node2D/boom")  # Adjust the path based on your scene structure

	if not box2 or not boom:
		print("Warning: 'box2' or 'boom' node not found in the scene tree.")

func _process(delta):
	# Print Egg4_2's current position
	#print("Egg4_2 current position: ", position)
	
	# Check if the nodes 'box2' and 'boom' should be deleted
	check_and_delete_static_bodies()

	# Move Egg4_2 to specific positions
	if position == Vector2(0, 192):
		move_to(Vector2(-64, 256))
	if position == Vector2(-256, 320):
		move_to(Vector2(-640, 64))

func check_and_delete_static_bodies():
	# Check conditions for deleting box2 and boom
	if position == Vector2(-320, -320) or position == Vector2(-832, 128):
		delete_static_bodies()

func delete_static_bodies():
	# Ensure 'box2' is valid and not already queued for deletion
	if is_instance_valid(box2) and not box2.is_queued_for_deletion():
		box2.queue_free()
		print("box2 deleted")
		box2 = null  # Clear reference to avoid using it again

	# Ensure 'boom' is valid and not already queued for deletion
	if is_instance_valid(boom) and not boom.is_queued_for_deletion():
		boom.queue_free()
		print("boom deleted")
		boom = null  # Clear reference to avoid using it again

func move_to(target_position: Vector2):
	position = target_position
	print("Egg4_2 moved to: ", position)
