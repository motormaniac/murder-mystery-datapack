# Called as a player whose booth has closed. Puts them back where they were before entering.
execute store result storage myst:booth user.id int 1 run scoreboard players get @s myst.id
function myst:booth/load_return with storage myst:booth user
function myst:booth/go_back with storage myst:booth go
tag @s remove myst.in_booth
tag @s remove myst.answered
scoreboard players reset @s myst.booth
scoreboard players reset @s myst.chooser
