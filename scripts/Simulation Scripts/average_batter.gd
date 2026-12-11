extends base_player

const BAT_SCRIPT = preload("res://scripts/Simulation Scripts/base_bat.gd")

# Called when the node enters the scene tree for the first time.
func _init() -> void:
	player_name = "Eight Ten"
	height = 70
	weight = 63.5029
	age = 28
	
	var bat_node = Node2D.new()
	bat_node.set_script(BAT_SCRIPT)
	add_child(bat_node)
	bat = bat_node
	#WARNING BAT NODE IS BLANK!
	bat.bat_material = "Maple"
	bat.bat_weight = 73
	bat.bat_length = 32
	bat.bat_diameter = 2.61
	bat.sweet_spot = 6.0
	
	
	
	
	swing_length = 7.3
	bat_speed = 76.3
	reaction_speed = 200
	batting_competence = 80.0
	tilt = 33.0
	
	distance_from_plate = 7.0
	
	Sprint_speed = 26
	steps_per_minute = 220
	contact_time = 0.17


func _on_Swing_Length_slider_value_changed(value: float) -> void:
	swing_length = value
	$"Swing Length".text = "Swing Length: " + str(value)

func _on_Swing_Length_slider_ready() -> void:
	$"Swing Length"/HSlider.set_value_no_signal(swing_length)
	$"Swing Length".text = "Swing Length: " + str(swing_length)

func _on_Bat_Speed_slider_value_changed(value: float) -> void:
	bat_speed = value
	$"Bat Speed".text = "Bat Speed: " + str(value)

func _on_Bat_Speed_slider_ready() -> void:
	$"Bat Speed"/HSlider.set_value_no_signal(bat_speed)
	$"Bat Speed".text = "Bat Speed: " + str(bat_speed)

func _on_Reaction_Speed_slider_value_changed(value: float) -> void:
	reaction_speed = value
	$"Reaction Speed".text = "Reaction Speed: " + str(reaction_speed)

func _on_Reaction_Speed_slider_ready() -> void:
	$"Reaction Speed"/HSlider.set_value_no_signal(reaction_speed)
	$"Reaction Speed".text = "Reaction Speed: " + str(reaction_speed) + "ms"
	
func _on_Batting_Competence_slider_value_changed(value: float) -> void:
	batting_competence = value
	$"Batting Competence".text = "Batting Competence: " + str(batting_competence)

func _on_Batting_Competence_slider_ready() -> void:
	$"Batting Competence"/HSlider.set_value_no_signal(batting_competence)
	$"Batting Competence".text = "Batting Competence: " + str(batting_competence)
	
func _on_Tilt_slider_value_changed(value: float) -> void:
	tilt = value
	$"Tilt".text = "Tilt: " + str(tilt)

func _on_Tilt_slider_ready() -> void:
	$"Tilt"/HSlider.set_value_no_signal(tilt)
	$"Tilt".text = "Tilt: " + str(tilt)
	
func _on_Distance_From_Plate_value_changed(value: float) -> void:
	distance_from_plate = value
	$"Distance From Plate".text = "Distance From Plate: " + str(distance_from_plate)

func _on_Distance_From_Plate_slider_ready() -> void:
	$"Distance From Plate"/HSlider.set_value_no_signal(distance_from_plate)
	$"Distance From Plate".text = "Distance From Plate: " + str(distance_from_plate)

func _on_height_slider_value_changed(value: float) -> void:
	height = value
	$Height.text = "Height: " + str(height)

func _on_height_slider_ready() -> void:
	$Height/VSlider.set_value_no_signal(height)
	$Height.text = "Height: " + str(height)
