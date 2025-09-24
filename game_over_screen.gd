extends Control  # The script is attached to a Control node

var game_over_scene: PackedScene

func _ready():
	var scene_path = "res://scenes/game_over_screen.tscn"
	game_over_scene = load(scene_path)

	if not game_over_scene:
		print("Error: Failed to load scene at path: ", scene_path)
