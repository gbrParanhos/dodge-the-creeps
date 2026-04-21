extends Node2D

@export var speed := 400
var screen_size # Size of the game window.
var touch_offset = Vector2(0, -80)

func start(pos):
	position = pos
	show()
	
func _ready() -> void:
	screen_size = get_viewport_rect().size
	hide()

func _process(delta):
	var velocity = Vector2.ZERO # The player's movement vector.
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

func _on_player_hit() -> void:
	hide()

func _input(event):
	var is_touch_input = event is InputEventScreenTouch and event is InputEventScreenDrag
	var is_mouse_input = event is InputEventMouseButton or (
		event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	)
	if is_touch_input or is_mouse_input:
		position = event.position + touch_offset
