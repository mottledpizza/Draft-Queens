extends Control

@export var controller: Control
var gravity = 9.81

func _ready() -> void:
	pass # Replace with function body.


func calc_grav(pitch: String, speed: float, x: float):
	var t = x/(speed)
	var solution =  (.5 * gravity) * pow(t,2)
	var target = Vector2.ZERO
	target.y = target.y + solution
	return target

func projectile_motion(projectile_velocity: Vector3):
	pass

func getGrav():
	return gravity
