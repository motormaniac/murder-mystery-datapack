# Called as a player in the booth test who just answered. Shows their picks, then asks the next question.
execute store result storage myst:test booth.question int 1 run scoreboard players get @s myst.test_step
execute store result storage myst:test booth.chooser int 1 run scoreboard players get @s myst.id
tellraw @s ["Your picks for question ",{score:{name:"@s",objective:"myst.test_step"}},":"]
tag @s add myst.asking
execute as @e[tag=myst.character] run function myst:test/booth/check_pick
tag @s remove myst.asking
scoreboard players add @s myst.test_step 1
execute if score @s myst.test_step matches ..3 run function myst:test/booth/ask
