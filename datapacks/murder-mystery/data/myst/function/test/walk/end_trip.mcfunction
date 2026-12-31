# Called as an NPC that finished its trip. Picks how long to wait before the next one.
scoreboard players reset @s myst.walk_to
# Players can't push it while it waits.
data modify entity @s immovable set value 1b
execute store result storage myst:npc delay.min int 1 run scoreboard players get .npc_wait_min myst.global
execute store result storage myst:npc delay.max int 1 run scoreboard players get .npc_wait_max myst.global
function myst:npc/pick_delay with storage myst:npc delay
execute store result score @s myst.walk_next run time query gametime
scoreboard players operation @s myst.walk_next += .delay myst
