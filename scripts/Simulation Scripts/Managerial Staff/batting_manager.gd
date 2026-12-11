extends Control

@export var controller: Control
@export var bat_physics: Control
var rng: RandomNumberGenerator
var player_manager: Control
var pitching_manager: Control
var physics: Control

var Batter: base_player
var Pitcher: base_player

var pitch_speed: float

func _ready() -> void:
	physics = controller.getPhysics()
	pitching_manager = controller.getPitchingManager()
	player_manager = controller.getPlayerManager()
	rng = controller.getRng()

func Bat(target: Vector2) -> void:
	Batter = player_manager.getBatter()
	Pitcher = player_manager.getPitcher()
	pitch_speed = pitching_manager.getPitchSpeed()
	#i/s -> i/ms
	#planning to expand this later
	var bat_speed = Batter.bat_speed
	#17.6 is conversion from m/h to i/s
	var time_to_react = Baseball.FROM_PITCHER_T_BATTER / ((pitch_speed * 17.6)/1000)
	time_to_react = time_to_react - ((Batter.swing_length * 12) / (( bat_speed * 17.6)/1000)) - 125
	var can_react = false
	if time_to_react > Batter.reaction_speed:
		can_react = true
	var guessed_pitch = predictPitch(can_react)
	if LogConfig.bat_config == true:
		print(guessed_pitch)
	swingBat(guessed_pitch, Baseball.FROM_PITCHER_T_BATTER / ((pitch_speed * 17.6)/1000), target, pitch_speed, bat_speed)


func predictPitch(can_react: bool ):
	var predicted_pitch: String
	if !can_react: 
		predicted_pitch = pitching_manager.select_pitch()
	else:
		predicted_pitch = pitching_manager.select_pitch(pitching_manager.getThrownPitch(), Batter.batting_competence)
	return predicted_pitch

func swingBat(guessed_pitch: String, ball_time: float,ball_strike_point, pitch_speed: float, bat_speed: float):
	var target = Vector2.ZERO
	
	target = pitching_manager.getBallTarget() + pitching_manager.get_pitch_spin(guessed_pitch, Pitcher.pitching_sauce) - physics.calc_grav(guessed_pitch,pitch_speed * 17.6, Baseball.FROM_PITCHER_T_BATTER)
	if LogConfig.bat_config == true:
		print("I'm Gonna Hit Here! ", target)
	var predicted_time_to_hit = snapped(rng.randfn(Pitcher.pitching_speeds[guessed_pitch], 2.0), 0.01)
	predicted_time_to_hit = Baseball.FROM_PITCHER_T_BATTER / ((predicted_time_to_hit * 17.6)/1000)
	if LogConfig.bat_config == true:
		print("time to hit: ",predicted_time_to_hit)
		print("ball time: ", ball_time)
	
	var batPoints: Array
	var angles: PackedFloat32Array
	if (predicted_time_to_hit - ball_time) < 0:
		#fyi it technically should be based off of the speed of the swing and the ball but uhhh i don't really care :P
		var distance_offset = (ball_time - predicted_time_to_hit)/2
		angles = batRot(predicted_time_to_hit,distance_offset,target)
		batPoints = createBatPoints(target)
		batPoints = rotateBatFuction(batPoints,angles[1], target)
		if LogConfig.bat_config == true:
			print("Swing is faster")
	elif (predicted_time_to_hit - ball_time) > 0:
		var distance_offset = (predicted_time_to_hit - ball_time)/2
		angles = batRot(predicted_time_to_hit,-distance_offset,target)
		batPoints = createBatPoints(target)
		batPoints = rotateBatFuction(batPoints,angles[1], target)
		if LogConfig.bat_config == true:
			print("Ball is faster!")
	elif (predicted_time_to_hit - ball_time) == 0:
		#statistically impossible... but just in case 
		if LogConfig.bat_config == true:
			print("Perfect!")
	if doesBallHitBat(batPoints, ball_strike_point):
		#WARNING got a random error here!!! no idea why needs checking
		var ball_final_velocity = bat_physics.calcBatPhysics(angles[0],angles[1],angles[2],ball_strike_point.y,target.y,Baseball.BALL_DIAMETER,Batter.getBat().bat_diameter,
		Baseball.BALL_WEIGHT,Batter.getBat().bat_weight, pitch_speed, bat_speed, Batter.getBat().bat_length,
		(batPoints[2] + batPoints[3])/2, (batPoints[0] + batPoints[1])/2, Batter.getBat().sweet_spot,ball_strike_point.x)
		


#gets the bat X angle
func batRot(time_to_hit: float, offset: float, target: Vector2):
	var bat_speed = Batter.swing_length / time_to_hit
	var new_distance = (bat_speed * offset) * 12
	var diamiter = Batter.getBat().bat_length * 2
	var rads_x = new_distance / (diamiter/2)
	var bat_height = Batter.height
	bat_height = (bat_height *.48) + (target.y / 10)
	print("Bat height is here: ",bat_height)
	var rads_y = atan2(bat_height - target.y,target.x + 17 + Batter.distance_from_plate)
	var tilt = ((Batter.tilt * (PI/180)) + rng.randf_range(-0.0872664626,0.0872664626)) - rads_x
	
	var angles_out: PackedFloat32Array
	angles_out.append(rads_x)
	angles_out.append(rads_y)
	angles_out.append(tilt )
	if LogConfig.bat_config == true:
		print("Y Rads ", angles_out[1])
		print("Tilt ", angles_out[2])
		print("X Rads ", angles_out[0])
	return angles_out

func createBatPoints(target: Vector2):
	var bat: base_bat
	bat = Batter.getBat()
	print("BAT DOES IT EXIST????: ", bat.bat_length)
	var height = bat.bat_diameter / 2
	var length = bat.bat_length
	var origin = target
	var vec2: Vector2
	#array is formated that 0 is the top of the tip, 1 is the bottom of the tip
	#2 is top of handle 3 is bottom of handle
	var bat_points = []
	var baseball_radius = Baseball.BALL_DIAMETER/2
	vec2 = origin
	vec2.x += bat.sweet_spot
	vec2.y -= height
	vec2 += Vector2(baseball_radius,- baseball_radius)
	bat_points.append(vec2)
	vec2 = origin
	vec2.x += bat.sweet_spot
	vec2.y += height
	vec2 += Vector2(baseball_radius,baseball_radius)
	bat_points.append(vec2)
	vec2 = origin
	vec2.x -= length - bat.sweet_spot
	vec2.y += height
	vec2 += Vector2(-baseball_radius,baseball_radius)
	bat_points.append(vec2)
	vec2 = origin
	vec2.x -= length - bat.sweet_spot
	vec2.y -= height
	vec2 += Vector2(-baseball_radius,-baseball_radius)
	bat_points.append(vec2)
	#fuck dis shit^^^^
	if LogConfig.bat_config == true:
		print("bat_points are: ", bat_points)
	return bat_points

func rotateBatFuction(bat_points: Array, Angle: float, target: Vector2):
	var origin = target
	Angle = -Angle
	for i in bat_points.size():
		var vec2 = bat_points[i]
		var vectemp = Vector2.ZERO
		vec2 -= target
		vectemp.x = (vec2.x * cos(Angle)) - (vec2.y * sin(Angle))
		vectemp.y = (vec2.x * sin(Angle)) + (vec2.y * cos(Angle))
		vectemp += target
		bat_points[i] = vectemp
	if LogConfig.bat_config == true:
		print("Angled bat is: ",bat_points)
	return bat_points

func doesBallHitBat(points_in: PackedVector2Array, target: Vector2):
	if Geometry2D.is_point_in_polygon(target,points_in):
		print("HIT")
	else:
		print("STRIKE")
	return Geometry2D.is_point_in_polygon(target,points_in)
