# Called to give seat 1 the turn and draw its buttons, keeping its items.
tag @e[tag=buckshot.active] remove buckshot.active
tag @e[tag=buckshot.seat_spot,scores={buckshot.seat=1}] add buckshot.active
execute as @e[tag=buckshot.active] at @s run function buckshot:turn/draw
