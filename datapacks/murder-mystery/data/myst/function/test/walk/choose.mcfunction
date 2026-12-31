# Called as an NPC at a waypoint. Picks a random connected waypoint to walk to, and avoids going straight back.
scoreboard players operation .at myst = @s myst.walk_at
scoreboard players operation .from myst = @s myst.walk_from
scoreboard players set .parent myst 0
execute as @e[type=minecraft:marker,tag=myst.waypoint] if score @s myst.waypoint = .at myst run scoreboard players operation .parent myst = @s myst.waypoint_parent

execute as @e[type=minecraft:marker,tag=myst.waypoint] if score @s myst.waypoint_parent = .at myst run tag @s add myst.option
execute as @e[type=minecraft:marker,tag=myst.waypoint] if score @s myst.waypoint = .parent myst run tag @s add myst.option
execute as @e[type=minecraft:marker,tag=myst.option] if score @s myst.waypoint = .from myst run tag @s remove myst.option

scoreboard players operation @s myst.walk_to = @e[type=minecraft:marker,tag=myst.option,sort=random,limit=1] myst.waypoint
scoreboard players set @s myst.walk_closest 2147483647
scoreboard players operation @s myst.walk_progress = .now myst
# A dead end finishes the trip early.
execute unless entity @e[type=minecraft:marker,tag=myst.option] run function myst:test/walk/end_trip
tag @e[type=minecraft:marker] remove myst.option
