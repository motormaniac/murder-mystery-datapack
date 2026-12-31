# Called as and at a player who needs a menu of every other character they haven't picked.
scoreboard players set @s myst.menu 0
scoreboard players enable @s myst.menu
scoreboard players enable @s myst.pick

data modify storage myst:menu options set value []
scoreboard players set .count myst 0
execute store result storage myst:menu pair.player int 1 run scoreboard players get @s myst.id
tag @s add myst.chooser
execute as @e[tag=myst.character,tag=!myst.chooser] run function myst:test/menu/add_character
tag @s remove myst.chooser
scoreboard players operation @s myst.options = .count myst
execute if score .count myst matches 0 run return run function myst:test/menu/finish

data modify storage myst:menu dialog set value {type:"minecraft:multi_action",title:"Choose a character",can_close_with_escape:true,after_action:"close",columns:1,actions:[]}
execute if score .menu_layout myst.global matches 1..2 run function myst:test/menu/build_buttons
execute if score .menu_layout myst.global matches 3 run function myst:test/menu/build_dropdown
execute if score .menu_layout myst.global matches 4 run function myst:test/menu/build_checkboxes
function myst:test/menu/show with storage myst:menu
