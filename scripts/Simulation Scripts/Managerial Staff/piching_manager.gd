extends Control

@export var controller: Control

var rng: RandomNumberGenerator
var player_manager: Control
var physics
var pitcher: base_player

var thrown_pitch: String
var ball_target: Vector2
var pitch_speed: float

func _ready() -> void:
	rng = controller.getRng()
	player_manager = controller.getPlayerManager()
	physics = controller.getPhysics()


func Pitch(strike_zone: Vector3):
	pitcher = player_manager.getPitcher()
	thrown_pitch = select_pitch()
	if LogConfig.pitch_config == true:
		print(thrown_pitch)
	
	if LogConfig.pitch_config == true:
		print(strike_zone)
	var target = Vector2.ZERO
	target.x = rng.randf_range(-(strike_zone.x/2) + 2,(strike_zone.x/2) + 2)
	target.y = rng.randf_range(-(strike_zone.y/2) + 2,(strike_zone.y/2) + 2)
	
	var gravity = physics.calc_grav(thrown_pitch, pitcher.pitching_speeds[thrown_pitch] * 17.6, Baseball.FROM_PITCHER_T_BATTER)
	var projected_target = target + gravity - get_pitch_spin(thrown_pitch,pitcher.pitching_sauce)
	ball_target = projected_target
	projected_target = throw(projected_target, thrown_pitch)
	if LogConfig.pitch_config == true:
		print("The Ball is Going Here! ",projected_target)
	return projected_target


#takes the perfered pitches in the player script and connects them to the pitch arsenals to select a pitch
func select_pitch(thrown_pitch: String = "null", competence: float = 0.0 ):
	var pitcher_arsenal: Array = pitcher.pitching_arsenal.duplicate()
	var pitch_weights: PackedFloat32Array
	
	#set the weights for all of the perfered pitches
	for i in pitcher_arsenal.size():
		if thrown_pitch == pitcher_arsenal[i]:
			pitch_weights.append(pitcher.perfered_pitches[pitcher_arsenal[i]] * (((competence/2)/100) + 1 ))
		else:
			pitch_weights.append(pitcher.perfered_pitches[pitcher_arsenal[i]])
	return pitcher_arsenal[rng.rand_weighted(pitch_weights)]


func get_pitch_spin(pitch: String, pitch_sauce: float):
	var pitch_type_info = Pitches.get_pitch_dic(pitch).duplicate()
	if pitcher.pitch_dominant_hand == "R":
		return pitch_type_info["R_Pitch"] * (pitch_sauce/100)
	if pitcher.pitch_dominant_hand == "L":
		return pitch_type_info["L_Pitch"] * (pitch_sauce/100)


func throw(target: Vector2,thrown_pitch: String):
	pitch_speed = snapped(rng.randfn(pitcher.pitching_speeds[thrown_pitch], 2.0), 0.01)
	var inches_per_sec = pitch_speed * 17.6
	
	#calc the accuracy of the throw
	var accuracy = 1 - pitcher.accuracy/100
	target.x = target.x + rng.randf_range(-(abs(target.x * accuracy) + (pitch_speed - 60)/10),abs(target.x * accuracy) + (pitch_speed - 60)/10)
	target.y = target.y + rng.randf_range(-(abs(target.y * accuracy) + (pitch_speed - 60)/10),abs(target.y * accuracy) + (pitch_speed - 60)/10)
	
	target = target + get_pitch_spin(thrown_pitch, rng.randfn(pitcher.pitching_sauce)) - physics.calc_grav(thrown_pitch,inches_per_sec, Baseball.FROM_PITCHER_T_BATTER)
	return target

func getPitchSpeed():
	return pitch_speed


func getThrownPitch():
	return thrown_pitch


func getBallTarget():
	return ball_target
