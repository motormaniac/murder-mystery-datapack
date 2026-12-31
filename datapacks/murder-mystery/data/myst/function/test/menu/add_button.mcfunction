# Called as a character that might go in a menu. Takes the IDs of the player choosing and of this character.
$execute if score .$(player)_$(character) myst.picked matches 1 run return 0
function myst:test/menu/read_name

$execute if score .menu_layout myst.global matches 1..2 run data modify storage myst:menu option set value {action:{type:"minecraft:run_command",command:"trigger myst.pick set $(character)"}}
execute if score .menu_layout myst.global matches 1..2 run data modify storage myst:menu option.label set from storage myst:menu name

$execute if score .menu_layout myst.global matches 3 run data modify storage myst:menu option set value {id:"$(character)"}
execute if score .menu_layout myst.global matches 3 run data modify storage myst:menu option.display set from storage myst:menu name

# The checkbox menu has room for 9 characters.
execute if score .menu_layout myst.global matches 4 if score .count myst matches 9.. run return 0
execute store result storage myst:menu box.number int 1 run scoreboard players get .count myst
data modify storage myst:menu box.player set from storage myst:menu pair.player
execute if score .menu_layout myst.global matches 4 run function myst:test/menu/add_checkbox with storage myst:menu box

data modify storage myst:menu options append from storage myst:menu option
scoreboard players add .count myst 1
