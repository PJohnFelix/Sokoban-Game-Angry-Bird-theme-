extends CharacterBody2D

var step_size = 64
var target_position = Vector2(832, -64)
var next_scene_path = "res://scenes/node_2d3.tscn"  # Path to the next scene
var label: Label  # Reference to the label
var music_player: AudioStreamPlayer  # Reference to the background music player

var egg2: Node2D  # Reference to Egg2_2
var target_positions = [Vector2(-192, 384), Vector2(576, 192)]  # Target positions for both eggs

var is_game_over = false

func _ready():
	# Find the label in the scene
	label = get_node("Label")  # Adjust path if necessary
	
	if label == null:
		print("Label node not found!")
	else:
		label.visible = false  # Start with the label hidden
	
	print("Egg initial position: ", position)

	# Find Egg2_2 in the scene
	egg2 = get_node("../Egg2_2")  # Adjust the path based on your scene structure
	
	# Find the AudioStreamPlayer node for background music
	music_player = get_node("AudioStreamPlayer")  # Adjust path if necessary
	
	if music_player == null:
		print("Music player node not found!")
	else:
		music_player.play()  # Start playing background music

@warning_ignore("unused_parameter")
func _process(delta):
	# Always print the current position of the egg
	print("Egg current position: ", position)

	if is_at_target_position() and not is_game_over:
		is_game_over = true
	
		game_over()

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
	if (position == Vector2(192, 640) and egg2.position == Vector2(384, -64)) or \
	   (position == Vector2(-448, 384) and egg2.position == Vector2(1024, 192)):
		return true
	return false
	

func game_over():
	print("Game Over! Egg2_1 and Egg2_2 reached target positions!")
	
	# Stop the background music
	if music_player != null:
		music_player.stop()

	# Show "Game Over" message and transition after delay
	if label != null:
		label.text = "Game Over!"
		label.visible = true  # Make the label visible

	# Create and start the timer
	var timer = Timer.new()
	timer.wait_time = 2.0  # 2 seconds delay
	timer.one_shot = true
	add_child(timer)
	timer.start()

	print("Timer started, waiting for timeout...")

	# Wait for the timer to timeout
	await timer.timeout

	print("Timer timeout reached, transitioning to the next scene...")

	# Verify the scene can be loaded
	var scene_resource = ResourceLoader.load(next_scene_path)
	if scene_resource == null:
		print("Error: Scene file cannot be loaded from path: ", next_scene_path)
		return

	get_tree().change_scene_to_file(next_scene_path)  # Transition to the next scene
