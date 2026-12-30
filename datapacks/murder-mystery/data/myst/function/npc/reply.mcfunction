# Called as and at an NPC when it's time to tap back. Checks every character within reach.
scoreboard players reset @s myst.reply_at
tag @s add myst.replier
execute store result storage myst:npc reach.blocks int 1 run scoreboard players get .npc_reach myst.global
function myst:npc/reply_in_reach with storage myst:npc reach
tag @s remove myst.replier
