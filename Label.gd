# label.gd
extends Label

func _ready():
	# Access the global singleton to get the total steps
	var global = get_tree().root.get_node("Global")
	if global:
		var total_steps_value = global.total_steps()
		text = "TOTAL NO OF STEPS           : %d" % total_steps_value
	else:
		text = "Global not found!"
