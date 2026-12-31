# Called as and at a player who just clicked a menu button.
scoreboard players operation .pick myst = @s myst.pick
scoreboard players set @s myst.pick 0
execute if score .pick myst matches ..-1 run return run function myst:test/menu/finish
execute if score .menu_layout myst.global matches 4 run return run function myst:test/menu/answer_checkboxes

# Players can type any number, so make sure it's a character they could have picked.
execute store result storage myst:menu pair.player int 1 run scoreboard players get @s myst.id
execute store result storage myst:menu pair.character int 1 run scoreboard players get .pick myst
tag @s add myst.chooser
execute as @e[tag=myst.character,tag=!myst.chooser] if score @s myst.id = .pick myst run tag @s add myst.choice
tag @s remove myst.chooser
execute if entity @e[tag=myst.choice] run function myst:test/menu/record with storage myst:menu pair
tag @e remove myst.choice

execute if score @s myst.picks >= .test_picks myst.global run return run function myst:test/menu/finish
function myst:test/menu/open
