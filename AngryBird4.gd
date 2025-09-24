extends CharacterBody2D

var step_size = 64  # Grid cell size
var move_vector = Vector2.ZERO
var can_move = true
var egg1: Node2D
var egg2: Node2D
var egg3: Node2D
var pig: Node2D
var badpig1: Node2D
var badpig2: Node2D
var badpig3: Node2D
var angry_bird_id = 1 
var move_count = 0  # Track the number of moves

func _ready():
	# Find the egg and bad pig nodes in the current scene
	egg1 = get_node("../Egg4_1")  # Adjust path to match the structure
	egg2 = get_node("../Egg4_2")  # Adjust path to match the structure
	egg3 = get_node("../Egg4_3")  # Corrected to initialize egg3
	pig = get_node("../badpig4")  # Adjust path to match the structure
	badpig1 = get_node("../badpig4_1")
	badpig2 = get_node("../badpig4_2")
	badpig3 = get_node("../badpig4_3")
	print("Egg1: ", egg1)
	print("Egg2: ", egg2)
	print("Egg3: ", egg3)
	print("Pig: ", pig)
	print("Bad Pig 1: ", badpig1)
	print("Bad Pig 2: ", badpig2)
	print("Bad Pig 3: ", badpig3)

func _unhandled_input(event):
	if event is InputEventKey and event.pressed and can_move:
		if event.keycode == KEY_RIGHT:
			move_vector = Vector2.RIGHT
		elif event.keycode == KEY_LEFT:
			move_vector = Vector2.LEFT
		elif event.keycode == KEY_UP:
			move_vector = Vector2.UP
		elif event.keycode == KEY_DOWN:
			move_vector = Vector2.DOWN
		else:
			move_vector = Vector2.ZERO

		if move_vector != Vector2.ZERO:
			var new_position = position + move_vector * step_size
			can_move = false
			move_towards(new_position)

func move_towards(target_position):
	# Move the Angry Bird
	var collision = move_and_collide(target_position - position)
	
	if collision:
		var collider = collision.get_collider()
		
		if collider.name == "badpig4":
			print("Angry Bird touched the pig!")
			hide_eggs()

		# Check for nearby eggs
		if collider == egg1:
			if move_egg(egg1):
				position = target_position  # Move Angry Bird if the egg moves
				print("Angry Bird and Egg1 moved.")
			else:
				print("Egg1 blocked by obstacle, Angry Bird can't move!")
		elif collider == egg2:
			if move_egg(egg2):
				position = target_position  # Move Angry Bird if the egg moves
				print("Angry Bird and Egg2 moved.")
			else:
				print("Egg2 blocked by obstacle, Angry Bird can't move!")
		elif collider == egg3:
			if move_egg(egg3):
				position = target_position  # Move Angry Bird if the egg moves
				print("Angry Bird and Egg3 moved.")
			else:
				print("Egg3 blocked by obstacle, Angry Bird can't move!")
		else:
			print("Angry Bird blocked by obstacle!")
			can_move = true  # Allow Angry Bird to move again
			return
	else:
		position = target_position  # Move Angry Bird if no collision occurred

	can_move = true

	# Notify both bad pigs to move
	if badpig1:
		badpig1.move_pig()
	if badpig2:
		badpig2.move_pig()
	if badpig3:
		badpig3.move_pig()	
	
	# Notify the pig to move
	if pig:
		print("Notifying pig to move")
		pig.move_pig()
	Global.update_total_steps(angry_bird_id, 1)  
	move_count += 1  # Increment the move count
	if move_count == 4:
		move_count = 0  # Reset move count after four moves

func move_egg(egg: Node2D) -> bool:
	if not egg:  # Check if egg is valid
		print("Error: Egg node is not valid.")
		return false
	
	var egg_new_position = egg.position + move_vector * step_size
	var egg_collision = egg.move_and_collide(egg_new_position - egg.position)

	if egg_collision:
		print("Egg hit an obstacle!")
		return false  # Block egg movement if there's a collision

	egg.position = egg_new_position
	return true  # Allow egg movement

func hide_eggs():
	if egg1:
		egg1.hide()  # Hide egg1 when Angry Bird touches the pig
		print("Egg1 has been hidden.")
	if egg2:
		egg2.hide()  # Hide egg2 when Angry Bird touches the pig
		print("Egg2 has been hidden.")
	if egg3:
		egg3.hide()  # Hide egg3 when Angry Bird touches the pig
		print("Egg3 has been hidden.")
