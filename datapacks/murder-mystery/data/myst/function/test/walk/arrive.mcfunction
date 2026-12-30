# Called as an NPC that reached the waypoint tagged myst.goal.
execute at @s rotated as @s positioned as @e[type=minecraft:marker,tag=myst.goal,limit=1] run tp @s ~ ~ ~ ~ ~
scoreboard players operation @s myst.walk_from = @s myst.walk_at
scoreboard players operation @s myst.walk_at = @s myst.walk_to
scoreboard players remove @s myst.walk_hops 1
execute if score @s myst.walk_hops matches 1.. run return run function myst:test/walk/choose
function myst:test/walk/end_trip
