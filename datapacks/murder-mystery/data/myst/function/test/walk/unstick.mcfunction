# Called as an NPC that has been blocked for too long. Its waypoint is tagged myst.goal.
execute at @s rotated as @s positioned as @e[type=minecraft:marker,tag=myst.goal,limit=1] run tp @s ~ ~ ~ ~ ~
function myst:test/walk/arrive
