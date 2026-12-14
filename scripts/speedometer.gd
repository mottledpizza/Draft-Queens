extends Control

@export var radius: float = 100.0
var pos = Vector2(radius, radius)

var minimum: float
var maximum: float
var val: float = 50.0

var needle

func update(value: float):
	if value < minimum:
		minimum = value
	if value > maximum:
		maximum = value
	needle.rotation = inverse_lerp(minimum, maximum, value) * PI

func reset():
	minimum = INF
	maximum = -INF

func _ready() -> void:
	needle = $Needle
	needle.position = pos
	needle.scale = Vector2(radius, 1)
	reset()

# there is no drawable circle node in Godot...
func _draw() -> void:
	draw_circle(pos, radius, Color.BLACK)
