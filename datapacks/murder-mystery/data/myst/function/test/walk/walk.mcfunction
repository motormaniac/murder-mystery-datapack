# Called as and at an NPC that is walking to a waypoint, every tick.
scoreboard players operation .to myst = @s myst.walk_to
execute as @e[type=minecraft:marker,tag=myst.waypoint] if score @s myst.waypoint = .to myst run tag @s add myst.goal
execute store result storage myst:walk step.speed double 0.01 run scoreboard players get .npc_speed myst.global
execute if score .npc_use_motion myst.global matches 1 run function myst:test/walk/push with storage myst:walk step
execute unless score .npc_use_motion myst.global matches 1 run function myst:test/walk/step with storage myst:walk step
tag @e[type=minecraft:marker] remove myst.goal
