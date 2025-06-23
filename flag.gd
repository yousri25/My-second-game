extends Area2D
@onready var win: AudioStreamPlayer2D = $"../Player/win"
var timer = Timer.new()
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))
	add_child(timer)
	timer.connect("timeout", Callable(self, "_on_Timer_timeout"))
	timer.wait_time = 1.2


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"): 
		win.play()
		body.win()
		timer.start()
func _on_Timer_timeout():
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")
