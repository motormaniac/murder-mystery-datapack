# Called as and at each character wearing a test outfit, every tick. Moves their floating name above them.
scoreboard players operation .id myst = @s myst.id
execute store result storage myst:test name.height double 0.1 run scoreboard players get #name_height myst.global
function myst:test/outfit/place_name with storage myst:test name
