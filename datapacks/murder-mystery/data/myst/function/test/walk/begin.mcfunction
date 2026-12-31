# Called as and at each NPC when the walking test starts.
scoreboard players operation @s myst.walk_at = @n[type=minecraft:marker,tag=myst.waypoint] myst.waypoint
scoreboard players set @s myst.walk_from 0
scoreboard players reset @s myst.walk_to
scoreboard players set @s myst.walk_hops 0
scoreboard players set @s myst.walk_next 0
tp @s @n[type=minecraft:marker,tag=myst.waypoint]
tag @s add myst.walker
