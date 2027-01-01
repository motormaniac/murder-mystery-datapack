# Called as each character, to check whether a player in the booth test picked it. The player is tagged myst.asking.
execute store result storage myst:test booth.choice int 1 run scoreboard players get @s myst.id
function myst:test/booth/show_pick with storage myst:test booth
