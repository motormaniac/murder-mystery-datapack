# Called as and at a player who confirmed a checkbox menu. Their answer is in .pick myst, with one digit for each checkbox.
execute store result storage myst:menu box.player int 1 run scoreboard players get @s myst.id
scoreboard players set .ten myst 10
scoreboard players operation .box myst = @s myst.options
function myst:test/menu/read_checkbox

execute store result score .ticked myst if entity @e[tag=myst.choice]
execute if score .ticked myst > .test_picks myst.global run tellraw @s "That's too many. Try again."
execute if score .ticked myst > .test_picks myst.global run tag @e remove myst.choice
execute if score .ticked myst > .test_picks myst.global run return run function myst:test/menu/open

scoreboard players operation @s myst.picks = .ticked myst
execute if entity @e[tag=myst.choice] run tellraw @s ["Picks: ",{selector:"@e[tag=myst.choice]"}]
tag @e remove myst.choice
function myst:test/menu/finish
