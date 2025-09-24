extends Control

@onready var restart_button = $RestartButton

func _input(event):
	# Check if the event is a mouse button press
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		# Check if the click position is within the button's global rect
		if restart_button.rect_global_has_point(event.position):
			_on_restart_pressed()

func _on_restart_pressed():
	# Change to the main game scene
	get_tree().change_scene("res://scenes/MainScene.tscn")  # Adjust the path as needed
