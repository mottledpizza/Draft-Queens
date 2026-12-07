extends base_player
#WARNING: THIS SCRIPT IS FOR TESTING PURPOSESES ONLY!!!
#remove me from the game once mother script is made

func _init() -> void:
	player_name = "Jesus Luzardo"
	height = 72
	age = 28
	
	pitch_dominant_hand = "L"
	pitching_arsenal = ["Sweeper","4-Seamer","Change Up", "Sinker"]
	accuracy = 90.0
	pitching_sauce = 95.0
	
	pitching_speeds["Sweeper"] = 86.4
	pitching_speeds["4-Seamer"] = 97.1
	pitching_speeds["Change Up"] = 86.3
	pitching_speeds["Sinker"] = 96.0
	
	perfered_pitches["Sweeper"] = 37
	perfered_pitches["4-Seamer"] = 25
	perfered_pitches["Change Up"] = 20
	perfered_pitches["Sinker"] = 18


func _on_accuracy_slider_value_changed(value: float) -> void:
	accuracy = value
	$Accuracy.text = "Accuracy: " + str(value)

func _on_accuracy_slider_ready() -> void:
	$Accuracy/HSlider.set_value_no_signal(accuracy)
	$Accuracy.text = "Accuracy: " + str(accuracy)

func _on_sauce_slider_value_changed(value: float) -> void:
	pitching_sauce = value
	$"Pitching Sauce".text = "Pitching Sauce: " + str(value)

func _on_sauce_slider_ready() -> void:
	$"Pitching Sauce"/HSlider.set_value_no_signal(pitching_sauce)
	$"Pitching Sauce".text = "Pitching Sauce: " + str(pitching_sauce)

func _on_speed_Sweeper_slider_value_changed(value: float) -> void:
	pitching_speeds["Sweeper"] = value
	$"Pitching Speed - Sweeper".text = "Pitching Speed - Sweeper: " + str(pitching_speeds["Sweeper"])

func _on_speed_Sweeper_slider_ready() -> void:
	$"Pitching Speed - Sweeper"/HSlider.set_value_no_signal(pitching_speeds["Sweeper"])
	$"Pitching Speed - Sweeper".text = "Pitching Speed - Sweeper: " + str(pitching_speeds["Sweeper"])
	
func _on_speed_Sinker_slider_value_changed(value: float) -> void:
	pitching_speeds["Sinker"] = value
	$"Pitching Speed - Sinker".text = "Pitching Speed - Sinker: " + str(pitching_speeds["Sinker"])

func _on_speed_Sinker_slider_ready() -> void:
	$"Pitching Speed - Sinker"/HSlider.set_value_no_signal(pitching_speeds["Sinker"])
	$"Pitching Speed - Sinker".text = "Pitching Speed - Sinker: " + str(pitching_speeds["Sinker"])
	
func _on_speed_4_Seamer_slider_value_changed(value: float) -> void:
	pitching_speeds["4-Seamer"] = value
	$"Pitching Speed - 4-Seamer".text = "Pitching Speed - 4-Seamer: " + str(pitching_speeds["4-Seamer"])

func _on_speed_4_Seamer_slider_ready() -> void:
	$"Pitching Speed - 4-Seamer"/HSlider.set_value_no_signal(pitching_speeds["4-Seamer"])
	$"Pitching Speed - 4-Seamer".text = "Pitching Speed - 4-Seamer: " + str(pitching_speeds["4-Seamer"])
	
func _on_speed_Change_Up_slider_value_changed(value: float) -> void:
	pitching_speeds["Change Up"] = value
	$"Pitching Speed - Change Up".text = "Pitching Speed - Change Up: " + str(pitching_speeds["Change Up"])

func _on_speed_Change_Up_slider_ready() -> void:
	$"Pitching Speed - Change Up"/HSlider.set_value_no_signal(pitching_speeds["Change Up"])
	$"Pitching Speed - Change Up".text = "Pitching Speed - Change Up: " + str(pitching_speeds["Change Up"])

func _on_height_slider_value_changed(value: float) -> void:
	height = value
	$Height.text = "Height: " + str(height)

func _on_height_slider_ready() -> void:
	$Height/VSlider.set_value_no_signal(height)
	$Height.text = "Height: " + str(height)


func _on_option_button_item_selected(index: int) -> void:
	match index:
		0:
			perfered_pitches["Sweeper"] = 37
			perfered_pitches["4-Seamer"] = 25
			perfered_pitches["Change Up"] = 20
			perfered_pitches["Sinker"] = 18
		1:
			perfered_pitches["Sweeper"] = 100
			perfered_pitches["4-Seamer"] = 0
			perfered_pitches["Change Up"] = 0
			perfered_pitches["Sinker"] = 0
		2:
			perfered_pitches["Sweeper"] = 0
			perfered_pitches["4-Seamer"] = 100
			perfered_pitches["Change Up"] = 0
			perfered_pitches["Sinker"] = 0
		3:
			perfered_pitches["Sweeper"] = 0
			perfered_pitches["4-Seamer"] = 0
			perfered_pitches["Change Up"] = 100
			perfered_pitches["Sinker"] = 0
		4:
			perfered_pitches["Sweeper"] = 0
			perfered_pitches["4-Seamer"] = 0
			perfered_pitches["Change Up"] = 0
			perfered_pitches["Sinker"] = 100
