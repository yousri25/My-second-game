extends CharacterBody2D
const JUMP_VELOCITY = -300.0
const BASE_SPEED = 110
const RUN_SPEED = 200
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2
var speed = BASE_SPEED
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
const JUMP = preload("res://SFX/jump.mp3")
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var timer = Timer.new()
@onready var audio_stream_player_2d_3: AudioStreamPlayer2D = $AudioStreamPlayer2D3




func _ready():
	add_child(timer)
	timer.connect("timeout", Callable(self, "_on_Timer_timeout"))
	timer.wait_time = 1.2




func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		$AudioStreamPlayer2D2.play()
		velocity.y = JUMP_VELOCITY
	var direction := Input.get_axis("move_left", "move_right")
	handle_animations(direction)
	if Input.is_action_pressed("run") and is_on_floor() and direction != 0:
		speed = RUN_SPEED
	else:
		speed = BASE_SPEED

	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true

	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()




func handle_animations(direction: float) -> void:
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("walk")
	else:
		animated_sprite.play("jump")



func die():
	$AudioStreamPlayer2D3.play()
	$AudioStreamPlayer2D.stop()
	print("player died")
	animated_sprite.play("die")
	set_physics_process(false)
	timer.start()
func _on_Timer_timeout():
	get_tree().reload_current_scene()
func win():
	$AudioStreamPlayer2D.stop()
	print("player win")
	animated_sprite.play("win")
	set_physics_process(false)
