extends Area2D

func _ready():
	# Connect the "body_entered" signal to the "_on_body_entered" method
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	print("Collision detected with:", body.name)
	if body.name == "Player":  # Ensure the body is the player
		body.die()  # Call the die function in the player script
