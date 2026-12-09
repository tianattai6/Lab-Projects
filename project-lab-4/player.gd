extends CharacterBody3D

@export var speed: float = 5.0
@export var jump_velocity: float = 5.0

var gravity: float = 9.8
var finished = false

func _physics_process(delta: float) -> void:
	# Gravity and jumping.
	if not is_on_floor():
		velocity.y -= gravity * delta
	elif Input.is_action_just_pressed("ui_accept"):
		velocity.y = jump_velocity

	# Arrow keys or WASD move the character on the X/Z plane.
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if Input.is_physical_key_pressed(KEY_A):
		direction.x -= 1.0
	if Input.is_physical_key_pressed(KEY_D):
		direction.x += 1.0
	if Input.is_physical_key_pressed(KEY_W):
		direction.y -= 1.0
	if Input.is_physical_key_pressed(KEY_S):
		direction.y += 1.0

	direction = direction.limit_length()
	velocity.x = direction.x * speed
	velocity.z = direction.y * speed
	move_and_slide()

	# Reset if the character falls off the level or R is pressed.
	if position.y < -5.0 or Input.is_physical_key_pressed(KEY_R):
		position = Vector3(-7.0, 0.85, 5.0)
		velocity = Vector3.ZERO
		
func win():
	if finished:
		return
	finished = true
	get_tree().call_deferred("change_scene_to_file", "res://win_screen.tscn")
