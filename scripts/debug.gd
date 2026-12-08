extends Control

# Lavender's TODO:
# make numbers adjustable before starting the games / at bats on the menu
# also add info related to hitting (requires editing the match_controler.gd script)
# probably at the very least average hit speed + hits vs strikes (vs balls but those dont exist)

@export var game_scene: PackedScene
var games: Array[Node]
var pitch_speed_total: float
var pitches_thrown: float

func update_info() -> void:
	var game_amount = games.size()
	pitches_thrown += game_amount
	for i in game_amount:
		var game = games[i]
		var controller = game.get_node("output container/Match Controler")
		$ResultsLabel.add_text("#%d: %s, %f mph\n" % [
			i + 1,
			controller.thrown_pitch,
			controller.pitch_speed
		])
		pitch_speed_total += controller.pitch_speed
	$AverageLabel.text = "average pitch: %f mph" % (pitch_speed_total / pitches_thrown)

func _on_start_button_pressed() -> void:
	pitch_speed_total = 0
	pitches_thrown = 0
	$StartButton.hide()
	$SimulateButton.show()
	$ResetButton.show()
	$ResultsLabel.add_text("matchup pitches (more in log):\n\n")
	for i in $AmountInput.value:
		var game = game_scene.instantiate()
		game.hide()
		print("\n\n--- MATCHUP #", i + 1, " ---") # ideally this would work when simulating too
		add_child(game)
		games.append(game)
	update_info()

func _on_simulate_button_pressed() -> void:
	SignalBus.StartGame.emit() # currently this just does 1 at bat. update if thats no longer true
	update_info()

func _on_reset_button_pressed() -> void:
	$ResetButton.hide()
	$SimulateButton.hide()
	$StartButton.show()
	$ResultsLabel.text = ""
	$AverageLabel.text = ""
	games.clear()
