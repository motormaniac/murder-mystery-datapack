# Character #a touched character #b
execute if score #a myst.var = #b myst.var run return 0
scoreboard players operation #lo myst.var = #a myst.var
scoreboard players operation #lo myst.var < #b myst.var
scoreboard players operation #hi myst.var = #a myst.var
scoreboard players operation #hi myst.var > #b myst.var
execute store result storage myst:tmp pair.a int 1 run scoreboard players get #a myst.var
execute store result storage myst:tmp pair.b int 1 run scoreboard players get #b myst.var
execute store result storage myst:tmp pair.lo int 1 run scoreboard players get #lo myst.var
execute store result storage myst:tmp pair.hi int 1 run scoreboard players get #hi myst.var
function myst:touch/pair with storage myst:tmp pair
