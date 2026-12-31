# Called as and at a walking NPC when NPCs move with Motion. Its waypoint is tagged myst.goal. Takes how far to move, in blocks.
# If the waypoint was deleted, the trip is over.
execute unless entity @e[type=minecraft:marker,tag=myst.goal] run return run function myst:test/walk/end_trip

# How far away the waypoint is, ignoring height. Positions here are in ten-thousandths of a block.
execute store result score .x myst run data get entity @s Pos[0] 10000
execute store result score .z myst run data get entity @s Pos[2] 10000
execute store result score .away_x myst run data get entity @e[type=minecraft:marker,tag=myst.goal,limit=1] Pos[0] 10000
execute store result score .away_z myst run data get entity @e[type=minecraft:marker,tag=myst.goal,limit=1] Pos[2] 10000
scoreboard players operation .away_x myst -= .x myst
scoreboard players operation .away_z myst -= .z myst
scoreboard players set .negative myst -1
execute if score .away_x myst matches ..-1 run scoreboard players operation .away_x myst *= .negative myst
execute if score .away_z myst matches ..-1 run scoreboard players operation .away_z myst *= .negative myst

# Close enough: less than one step away.
execute store result score .step myst run data get storage myst:walk step.speed 10000
execute if score .away_x myst <= .step myst if score .away_z myst <= .step myst run return run function myst:test/walk/arrive

# If something has blocked it for too long, skip ahead.
scoreboard players operation .away_x myst += .away_z myst
execute if score .away_x myst < @s myst.walk_closest run scoreboard players operation @s myst.walk_progress = .now myst
scoreboard players operation @s myst.walk_closest < .away_x myst
scoreboard players operation .blocked myst = .now myst
scoreboard players operation .blocked myst -= @s myst.walk_progress
execute if score .blocked myst > .npc_stuck_time myst.global run return run function myst:test/walk/unstick

# Turn towards the waypoint, then find how far one step forward is along each axis.
execute facing entity @e[type=minecraft:marker,tag=myst.goal,limit=1] feet rotated ~ 0 run rotate @s ~ ~
$execute at @s positioned ^ ^ ^$(speed) summon minecraft:marker run function myst:test/walk/measure_step
scoreboard players operation .step_x myst -= .x myst
scoreboard players operation .step_z myst -= .z myst

# Keep the up and down motion, so gravity and stairs work.
data modify storage myst:walk motion set from entity @s Motion
execute store result storage myst:walk motion[0] double 0.0001 run scoreboard players get .step_x myst
execute store result storage myst:walk motion[2] double 0.0001 run scoreboard players get .step_z myst
execute store result score .grounded myst run data get entity @s OnGround
execute if score .grounded myst matches 1 run function myst:test/walk/maybe_jump
data modify entity @s Motion set from storage myst:walk motion
