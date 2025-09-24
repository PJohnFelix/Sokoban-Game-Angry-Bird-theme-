extends CharacterBody2D

var step_size = 64
var target_position = Vector2(832, -64)

func move_egg1(direction: Vector2) -> bool:
	var move_vector = direction * step_size
	var collision = move_and_collide(move_vector)

	if collision:
		var collider = collision.get_collider()
		if collider.is_in_group("obstacles"):
			print("Egg1 blocked by obstacle.")
			return false

	position += move_vector
	print("Egg1 moved to: ", position)
	return true

func is_at_target_position() -> bool:
	return position.distance_to(target_position) < step_size

func game_over():
	print("Egg1 has reached the target position! Game Over!")
	# Add the game-over logic here for Egg1.
