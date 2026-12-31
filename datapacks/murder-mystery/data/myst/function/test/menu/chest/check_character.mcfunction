# Called as each character, at a menu chest that was just clicked.
execute store result storage myst:menu icon.id int 1 run scoreboard players get @s myst.id
tag @s add myst.choice
function myst:test/menu/chest/find_clicker with storage myst:menu icon
tag @s remove myst.choice
