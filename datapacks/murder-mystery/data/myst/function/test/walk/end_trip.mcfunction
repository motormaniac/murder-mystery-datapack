# Called as an NPC that finished its trip. Picks how long to wait before the next one.
scoreboard players reset @s myst.walk_to
# Stop where it is, but keep falling if it's in the air.
data modify storage myst:walk motion set from entity @s Motion
data modify storage myst:walk motion[0] set value 0d
data modify storage myst:walk motion[2] set value 0d
data modify entity @s Motion set from storage myst:walk motion
execute store result storage myst:npc delay.min int 1 run scoreboard players get .npc_wait_min myst.global
execute store result storage myst:npc delay.max int 1 run scoreboard players get .npc_wait_max myst.global
function myst:npc/pick_delay with storage myst:npc delay
execute store result score @s myst.walk_next run time query gametime
scoreboard players operation @s myst.walk_next += .delay myst
