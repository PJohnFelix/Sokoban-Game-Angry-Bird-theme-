extends Area2D

signal game_over  # Signal to notify that the game is over

func _on_Nest_body_entered(body):
	if body.name == "Egg":
		print("Egg reached the nest, game over!")
		emit_signal("game_over")
