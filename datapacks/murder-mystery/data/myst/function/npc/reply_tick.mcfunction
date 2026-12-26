scoreboard players remove @s myst.reply 1
execute if score @s myst.reply matches 0.. run return 0
scoreboard players operation #a myst.var = @s myst.id
scoreboard players operation #b myst.var = @s myst.reply_to
# Only if the other character is still within reach
tag @s add myst.replying
execute as @e[distance=..4] if score @s myst.id = #b myst.var run function myst:npc/reply
tag @s remove myst.replying
