# Player Stats:
**All can be found in base_player script**
*player_name*: string - the name that the player goes by
*height*: float - inches - the height of the player
*age*: int - years - the age of the player
*weight*: float - kilograms - the weight of the player, primarily used for calculating running acceleration

*pitch_dominant_hand*: string - can be left, right, or ambidextrous, dictates what hand the ball leaves from
*pitching_arsenal*: Array - full of strings that are the names of different pitches, dictates which pitches the pitcher uses.
*accuracy*: float - % - modifies the accuracy of the pitch - currently makes accuracy worse when over 100%.
*pitching_sauce*: float - % - the amount of spin a pitcher will put on a ball. Percentage of base spin for a pitch
*pitching_speed*: dictionary - mph - Determined by player stats, is how fast a pitcher will throw each type of pitch
*perfered_pitches*: dictionary - holds the weights of the pitches, used to determine which pitches will be used more often

*swing_length*: float - feet - the distance the bat travels when swung.
*bat_speed*: float - mph - the speed at which the bat is swung
*reaction_speed*: int - milliseconds - the time the batter has to react to the pitch
*batting_competence*: float - % - increases the chance to predict which pitch is thrown
*tilt*: float - degrees - the angle at which the batter is aiming to hit the ball, pivoting on the z axis moving on the y axis
*distance_from_plate*: float - inches - the distance that the batter stands away from home plate

*sprint_speed*: float - feet per second - top speed at which the player can run
*steps_per_minute*: float - the amount of steps the player can reach per minute used for acceleration calculation
*contact_time*: float - seconds - the amount of time that a players foot is on the ground for when running.

# Bat Stats
found in base_bat
*bat_material*: string - used with the help of a dictionary to find the material properties of the bat, currently does nothing
*bat_weight*: int - ounces - the weight of the bat
*bat_length*: int - inches - the length of the bat
*bat_diameter*: float - inches - the diameter of the bat
*sweet_spot*: float - inches - the point of the nest spot for the bat to make contact with the ball, measured from the tip of the bat

# Baseball Constants
found in Baseball, a global script
*STRIKE_ZONE*: Vector3 - inches - defines the size of the strike zone, default is (17,0,17)
*STRIKE_ZONE_HEIGHT_PERCENT*: float - % - the percent of the human body that the strike zone is, effects the height of the zone. 
*FROM_PITCHER_TO_BATTER*: int - inches - the distance from the pitcher to the batter, default is 766
*PITCHER_MOUNT_HEIGHT*: int - inches - the added height of the pitching mount to the pitcher default is 10.
*DIAMOND_DISTANCE*: int - inches - the distance that the diamonds are from each other default is 1080.

*BALL_DIAMETER*: float - inches - the diameter of a baseball, default is 2.9
*BALL_WEIGHT*: float - ounces - the weight of a baseball, default is 5.1

# Physics Stats
found in physics
*gravity*: float - meters per second squared - the acceleration of the earths gravity default is 9.81


# Pitches Stats
found in Pitches, is a global
holds all of the spin information for all of the following pitches: 
*Four_seamer*
*Slider_Pitch*
*Sinker*
*Cutter*
*Change_up*
*Curve_pitch*
*Splitter*
*Slurve*