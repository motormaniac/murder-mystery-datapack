# Called for any random number. Sets .roll buckshot to a number from 0 up to, but not including, .size buckshot.
execute store result score .roll buckshot run random value 0..839999
scoreboard players operation .roll buckshot %= .size buckshot
