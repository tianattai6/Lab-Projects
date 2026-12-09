extends Node2D

@export var speed: float = 300.0

func _process(delta: float) -> void:
	# Reads arrow keys using Godot's built-in input actions.
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# Holding Space changes the player's color and doubles speed.
	if Input.is_physical_key_pressed(KEY_SPACE):
		$Body.color = Color(1.0, 0.65, 0.3)
		position += direction * speed * 2.0 * delta
	else:
		$Body.color = Color(0.35, 0.85, 0.9)
		position += direction * speed * delta
	
	# Keeps the player inside the play area.
	position.x = clampf(position.x, 20.0, 620.0)
	position.y = clampf(position.y, 100.0, 380.0)
