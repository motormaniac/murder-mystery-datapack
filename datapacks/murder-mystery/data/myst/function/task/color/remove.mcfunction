# Called by a player or command block, within 8 blocks of the color station to remove.
execute as @n[type=minecraft:marker,tag=myst.color_station,distance=..8] at @s run function myst:task/color/remove_this
