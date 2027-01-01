# Called whenever someone sits down or leaves while no game is running, and after each game. Redraws every seat.
function buckshot:panel/clear
execute store result score .players buckshot if entity @e[type=minecraft:marker,tag=buckshot.taken]
execute as @e[type=minecraft:marker,tag=buckshot.seat_spot,tag=!buckshot.taken] at @s run function buckshot:lobby/draw_open
execute as @e[type=minecraft:marker,tag=buckshot.seat_spot,tag=buckshot.taken] at @s run function buckshot:lobby/draw_taken
execute as @e[type=minecraft:marker,tag=buckshot.seat_spot] run function buckshot:seat/draw_plate
