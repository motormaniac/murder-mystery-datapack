# Runs as an NPC that was just hit. Only continue if this toucher is the one who hit it.
scoreboard players set #hit myst.var 0
execute on attacker if entity @s[tag=myst.toucher] run scoreboard players set #hit myst.var 1
execute if score #hit myst.var matches 0 run return 0
scoreboard players operation #b myst.var = @s myst.id
function myst:touch/record
