# Called as and at a walking NPC when NPCs move by teleporting. Its waypoint is tagged myst.goal. Takes how far to move, in blocks.
# If the waypoint was deleted, the trip is over.
execute unless entity @e[type=minecraft:marker,tag=myst.goal] run return run function myst:test/walk/end_trip
$execute if entity @e[type=minecraft:marker,tag=myst.goal,distance=..$(speed)] run return run function myst:test/walk/arrive
$execute facing entity @e[type=minecraft:marker,tag=myst.goal,limit=1] feet run tp @s ^ ^ ^$(speed) ~ ~
# Look straight ahead, even on stairs.
execute at @s run rotate @s ~ 0
