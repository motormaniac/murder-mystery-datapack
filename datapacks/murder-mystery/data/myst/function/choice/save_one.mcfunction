# Called as each pick when a choice is saved. The question and chooser are already in storage.
execute store result storage myst:choice pick.choice int 1 run scoreboard players get @s myst.id
function myst:choice/write with storage myst:choice pick
