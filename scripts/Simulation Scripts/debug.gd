extends Control

# might add hitting info later

@export var game_scene: PackedScene
@export var sim_speed_update_interval: float = 1.0

var games: Array[Node]
var fps: int
var sim_time: int
var real_time: float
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
			controller.pitching_manager.thrown_pitch,
			controller.pitching_manager.pitch_speed
		])
		pitch_speed_total += controller.pitching_manager.pitch_speed
	$AverageLabel.text = "average pitch: %f mph" % (pitch_speed_total / pitches_thrown)

func _process(delta: float) -> void:
	if not games: return

	real_time += delta
	if real_time > sim_speed_update_interval:
		var ips = 1000000.0 * fps / sim_time
		$SpeedLabel.text = "simulation speed: %f innings per second" % ips
		$Speedometer.update(ips)
		fps = 0
		sim_time = 0
		real_time -= sim_speed_update_interval

	var start_ticks = Time.get_ticks_usec()
	SignalBus.StartGame.emit() # wont return until simulating done for all games
	var end_ticks = Time.get_ticks_usec()
	sim_time += end_ticks - start_ticks
	fps += 1

	update_info()


func _on_start_button_pressed() -> void:
	pitch_speed_total = 0
	pitches_thrown = 0
	sim_time = 0
	real_time = 0
	fps = 0
	$StartButton.hide()
	$ResetButton.show()
	$ResultsLabel.text = "matchup pitches (more in log):\n\n"
	for i in $AmountInput.value:
		var game = game_scene.instantiate()
		game.hide()
		print("\n\n--- MATCHUP #", i + 1, " ---") # ideally this would work when simulating too
		add_child(game)
		games.append(game)

func _on_reset_button_pressed() -> void:
	$ResetButton.hide()
	$StartButton.show()
	for game in games:
		game.queue_free()
	games.clear()
	$Speedometer.reset()
