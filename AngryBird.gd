extends CharacterBody2D

var step_size = 64  # Grid cell size
var move_vector = Vector2.ZERO
var can_move = true
var egg: Node2D
var pig: Node2D
var move_count = 0  # Track the number of moves
var angry_bird_id = 1  # Assign a unique ID for each AngryBird instance

func _ready():
	# Find the egg and pig nodes in the current scene
	egg = get_node("../Egg")  # Adjust path to match the structure
	pig = get_node("../badpig")  # Adjust path to match the structure
	print("Egg: ", egg)
	print("Pig: ", pig)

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
		
		if collider.name == "badpig":
			print("Angry Bird touched the pig!")
			hide_egg()
		
		if collider.name == "Egg":
			if move_egg(collider):
				position = target_position  # Move Angry Bird if the egg moves
				print("Angry Bird and egg moved.")
			else:
				print("Egg blocked by obstacle, Angry Bird can't move!")
		else:
			print("Angry Bird blocked by obstacle!")
			can_move = true  # Do not allow Angry Bird to move if blocked
			return  # Exit the function if blocked by an obstacle
	else:
		position = target_position  # Move Angry Bird if no collision occurred

	can_move = true

	# Notify the pig to move
	if pig:
		print("Notifying pig to move")
		pig.move_pig()

	# Update the global step counter
	Global.update_total_steps(angry_bird_id, 1)  # 1 step for each move

	move_count += 1  # Increment the move count
	if move_count == 4:
		move_count = 0  # Reset move count after four moves

@warning_ignore("shadowed_variable")
func move_egg(egg: Node2D) -> bool:
	var egg_new_position = egg.position + move_vector * step_size
	var egg_collision = egg.move_and_collide(egg_new_position - egg.position)

	if egg_collision:
		print("Egg hit an obstacle!")
		return false  # Block egg movement if there's a collision

	egg.position = egg_new_position
	return true  # Allow egg movement

func hide_egg():
	if egg:
		#egg.hide()  # Hide the egg when Angry Bird touches the pig
		print("Egg has been hidden.")
