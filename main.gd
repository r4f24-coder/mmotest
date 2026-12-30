extends Node2D

const SPEED := 400.0
const SIZE := 60.0

var player_pos: Vector2
var target_pos: Vector2

func _ready():
	player_pos = get_viewport_rect().size / 2.0
	target_pos = player_pos

func _input(event):
	if event is InputEventScreenTouch and event.pressed:
		target_pos = event.position
	elif event is InputEventScreenDrag:
		target_pos = event.position

func _process(delta):
	player_pos = player_pos.move_toward(target_pos, SPEED * delta)
	queue_redraw()

func _draw():
	draw_rect(get_viewport_rect(), Color(0.15, 0.3, 0.15))
	draw_rect(Rect2(player_pos - Vector2(SIZE, SIZE) / 2.0, Vector2(SIZE, SIZE)), Color.RED)
