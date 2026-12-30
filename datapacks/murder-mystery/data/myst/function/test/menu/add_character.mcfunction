# Called as each character that might go in a menu.
execute store result storage myst:menu pair.character int 1 run scoreboard players get @s myst.id
function myst:test/menu/add_button with storage myst:menu pair
