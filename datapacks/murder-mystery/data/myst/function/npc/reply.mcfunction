# Called as and at an NPC when it's time to tap back. Checks every character within reach.
scoreboard players reset @s myst.reply_at
tag @s add myst.replier
execute as @e[tag=myst.character,tag=!myst.replier,distance=..4] run function myst:npc/reply_to
tag @s remove myst.replier
