extends CollisionShape2D

# Ensure the egg is in the "egg" group
func _ready():
	add_to_group("egg")
