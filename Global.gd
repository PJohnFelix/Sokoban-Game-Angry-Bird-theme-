# Global.gd
extends Node

var total_steps_angry_bird = 0
var total_steps_angry_bird2 = 0
var total_steps_angry_bird3 = 0
var total_steps_angry_bird4 = 0

func update_total_steps(angry_bird_id: int, steps: int):
	match angry_bird_id:
		1:
			total_steps_angry_bird += steps
		2:
			total_steps_angry_bird2 += steps
		3:
			total_steps_angry_bird3 += steps
		4:
			total_steps_angry_bird4 += steps

func total_steps() -> int:
	return total_steps_angry_bird + total_steps_angry_bird2 + total_steps_angry_bird3 + total_steps_angry_bird4
