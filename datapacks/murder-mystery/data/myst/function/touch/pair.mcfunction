# Save when a touched b, then see if b touched a recently enough to make a handshake
$execute store result storage myst:round touch."$(a)_$(b)" int 1 run scoreboard players get #now myst.var
scoreboard players set #age myst.var 2147483647
$execute if data storage myst:round touch."$(b)_$(a)" store result score #age myst.var run data get storage myst:round touch."$(b)_$(a)"
execute unless score #age myst.var matches 2147483647 run function myst:touch/age
execute if score #age myst.var <= #window myst.var run return run function myst:touch/handshake with storage myst:tmp pair
function myst:touch/waiting with storage myst:tmp pair
