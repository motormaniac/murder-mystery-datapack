# Called as a player whose checkboxes are being read, once for each, from last to first.
scoreboard players remove .box myst 1
execute if score .box myst matches ..-1 run return 0
scoreboard players operation .digit myst = .pick myst
scoreboard players operation .digit myst %= .ten myst
scoreboard players operation .pick myst /= .ten myst
execute store result storage myst:menu box.number int 1 run scoreboard players get .box myst
execute if score .digit myst matches 1 run function myst:test/menu/mark_choice with storage myst:menu box
function myst:test/menu/read_checkbox
