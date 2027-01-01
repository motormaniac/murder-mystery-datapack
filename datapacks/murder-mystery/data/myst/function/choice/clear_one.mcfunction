# Called as each character, in case it was picked earlier. The question and chooser are already in storage.
execute store result storage myst:choice pick.choice int 1 run scoreboard players get @s myst.id
function myst:choice/erase with storage myst:choice pick
