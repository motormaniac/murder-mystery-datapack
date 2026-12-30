# Called as an NPC that was just tapped. Picks when it will tap back, unless it's already about to.
execute if score @s myst.reply_at matches 0.. run return 0
execute store result score @s myst.reply_at run time query gametime
execute store result storage myst:npc delay.min int 1 run scoreboard players get .npc_reply_min myst.global
execute store result storage myst:npc delay.max int 1 run scoreboard players get .npc_reply_max myst.global
function myst:npc/pick_delay with storage myst:npc delay
scoreboard players operation @s myst.reply_at += .delay myst
