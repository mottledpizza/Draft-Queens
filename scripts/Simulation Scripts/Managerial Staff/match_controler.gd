extends Control


@export var pitching_manager: Control
@export var player_manager: Control
@export var batting_manager: Control
@export var running_manager: Control
@export var field_manager: Control
@export var statium_manager: Control
@export var physics: Control

var rng = RandomNumberGenerator.new()

func _ready() -> void:
	SignalBus.StartGame.connect(playDaGame)
	playDaGame()

func playDaGame():
	var batter = player_manager.getBatter()
	var strike_zone = Baseball.get_strikezone(batter.height)
	var target = pitching_manager.Pitch(strike_zone)
	batting_manager.Bat(target)
	print("acceleration time! ",batter.get_acceleration())
	running_manager.steal_base()

func getRng():
	return rng

func getPlayerManager():
	return player_manager

func getPitchingManager():
	return pitching_manager

func getBattingManager():
	return batting_manager

func getRunningManager():
	return running_manager

func getFieldingManager():
	return field_manager

func getStatiumManager():
	return statium_manager

func getPhysics():
	return physics

#What's this funcion for?
#func getWhereBallThrownFrom():
	#var gravity = calc_grav(thrown_pitch, team_1.getPitcher().pitching_speeds[thrown_pitch])
#	var spot_thrown_from = ball_target - gravity + get_pitch_spin(thrown_pitch,team_1.getPitcher().pitching_sauce)
#	return spot_thrown_from
	
