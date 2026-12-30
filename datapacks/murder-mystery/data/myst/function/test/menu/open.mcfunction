# Called as and at a player who needs a menu of every other character they haven't picked.
scoreboard players set @s myst.menu 0
scoreboard players enable @s myst.menu
scoreboard players enable @s myst.pick

data modify storage myst:menu dialog set value {type:"minecraft:multi_action",title:"Choose a character",can_close_with_escape:true,after_action:"close",columns:1,actions:[]}
execute store result storage myst:menu pair.player int 1 run scoreboard players get @s myst.id
tag @s add myst.chooser
execute as @e[tag=myst.character,tag=!myst.chooser] run function myst:test/menu/add_character
tag @s remove myst.chooser

execute unless data storage myst:menu dialog.actions[0] run return run function myst:test/menu/finish
data modify storage myst:menu dialog.actions append value {label:"Skip",action:{type:"minecraft:run_command",command:"trigger myst.pick set -1"}}
function myst:test/menu/show with storage myst:menu
