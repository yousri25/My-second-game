extends Area2D
@onready var coins: AudioStreamPlayer2D = $"../../Player/coins"



func _on_body_entered(body: Node2D) -> void:
	coins.play()
	queue_free()
