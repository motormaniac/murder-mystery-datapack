scoreboard players operation #lo myst.var = #a myst.var
scoreboard players operation #lo myst.var < @s myst.id
scoreboard players operation #hi myst.var = #a myst.var
scoreboard players operation #hi myst.var > @s myst.id
execute store result storage myst:tmp pair.lo int 1 run scoreboard players get #lo myst.var
execute store result storage myst:tmp pair.hi int 1 run scoreboard players get #hi myst.var
function myst:debug/list_print with storage myst:tmp pair
