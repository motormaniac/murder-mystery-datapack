# Called by an admin once waypoints are placed. Every NPC moves to its nearest waypoint and starts walking.
execute unless entity @e[type=minecraft:marker,tag=myst.waypoint] run return run tellraw @s "Place some waypoints first"
execute as @e[tag=myst.npc] at @s run function myst:test/walk/begin
