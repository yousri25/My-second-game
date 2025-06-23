extends Area2D

@onready var win: AudioStreamPlayer2D = $"../Player/win"
var timer = Timer.new()

# Add a variable to store the target scene
@export var target_scene: String = "res://scenes/level_2.tscn"

func _ready():
	print("Flag ready! Win node:", win)
	connect("body_entered", Callable(self, "_on_body_entered"))
	add_child(timer)
	timer.connect("timeout", Callable(self, "_on_Timer_timeout"))
	timer.wait_time = 1.2

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"): 
		print("Player entered the flag area!")
		win.play()
		body.win()
		timer.start()

func _on_Timer_timeout():
	print("Timer timeout! Changing scene to:", target_scene)

	# Load the transition scene
	#var transition = preload("res://Transition.tscn").instantiate()
	#get_tree().root.add_child(transition)

	# Wait for the fade-out to complete
	#await transition.fade_out()

	# Change the scene
	get_tree().change_scene_to_file(target_scene)
