extends Control
@export var controller: Control
var player_manager: Control
var rng: RandomNumberGenerator
var physics: Control

var Runner: base_player
func _ready() -> void:
	rng = controller.getRng()
	player_manager = controller.getPlayerManager()
	physics = controller.getPhysics()

func steal_base(lead: float = 0.0):
	Runner = player_manager.getBatter()
	var time: float
	#can be used later for smal variences of sliding
	var top_speed = (Runner.Sprint_speed * 0.3048)
	var coefficient_of_friction = 0.2
	var deceleration = (top_speed**2.0)/(2.0 *  physics.getGrav() * coefficient_of_friction) 
	
	deceleration = (0.0 - top_speed**2.0) / (deceleration * 2)
	deceleration = abs(deceleration)
	print(deceleration)
	var a = (top_speed/(2 * Runner.get_acceleration()))
	var b = (((Baseball.DIAMOND_DISTANCE - lead) * 0.0254) / top_speed)
	var c = ((top_speed - (top_speed - (deceleration * rng.randf_range(0.5, 0.7) )))**2) / (2 * top_speed * deceleration)
	time = a + b + c
	print("final sprint time is: ", time)
