# Called as and at each character that needs an outfit. Gives them the next color, and a floating name.
scoreboard players operation @s myst.color = #next_color myst
scoreboard players add #next_color myst 1
execute if score #next_color myst matches 12.. run scoreboard players set #next_color myst 0

tag @s add myst.dressed
effect give @s minecraft:invisibility infinite 0 true
# Red
execute if score @s myst.color matches 0 run function myst:test/outfit/wear {color:13637656}
# Blue
execute if score @s myst.color matches 1 run function myst:test/outfit/wear {color:2111696}
# Yellow
execute if score @s myst.color matches 2 run function myst:test/outfit/wear {color:16769056}
# Green
execute if score @s myst.color matches 3 run function myst:test/outfit/wear {color:1077272}
# White
execute if score @s myst.color matches 4 run function myst:test/outfit/wear {color:16777215}
# Purple
execute if score @s myst.color matches 5 run function myst:test/outfit/wear {color:7870640}
# Orange
execute if score @s myst.color matches 6 run function myst:test/outfit/wear {color:16744448}
# Cyan
execute if score @s myst.color matches 7 run function myst:test/outfit/wear {color:1624280}
# Pink
execute if score @s myst.color matches 8 run function myst:test/outfit/wear {color:16744640}
# Lime
execute if score @s myst.color matches 9 run function myst:test/outfit/wear {color:7401504}
# Brown
execute if score @s myst.color matches 10 run function myst:test/outfit/wear {color:6830096}
# Black
execute if score @s myst.color matches 11 run function myst:test/outfit/wear {color:1052688}

# The game may hide an invisible character's own name, so test a floating one that follows them.
tag @s add myst.naming
summon minecraft:text_display ~ ~2.1 ~ {Tags:["myst.name_tag","myst.new"],billboard:"center",teleport_duration:2,text:{selector:"@e[tag=myst.naming]"}}
scoreboard players operation @e[type=minecraft:text_display,tag=myst.new] myst.id = @s myst.id
tag @e[type=minecraft:text_display,tag=myst.new] remove myst.new
tag @s remove myst.naming
