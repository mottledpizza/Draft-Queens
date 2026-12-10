extends Control

@export var team_1: base_team
@export var team_2: base_team

func getPitcher():
	return team_1.getPitcher()

func getBatter():
	return team_2.getCurrentBatter()
