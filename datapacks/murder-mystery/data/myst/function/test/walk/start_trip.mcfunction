# Called as an NPC that has finished waiting. Picks how many waypoints to visit, then the first one.
data modify storage myst:npc delay.min set value 1
execute store result storage myst:npc delay.max int 1 run scoreboard players get .npc_max_hops myst.global
function myst:npc/pick_delay with storage myst:npc delay
scoreboard players operation @s myst.walk_hops = .delay myst
scoreboard players set @s myst.walk_from 0
function myst:test/walk/set_physics
function myst:test/walk/choose
