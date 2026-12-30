# Called as a character that might go in a menu. Takes the IDs of the player choosing and of this character.
$execute if score .$(player)_$(character) myst.picked matches 1 run return 0
$data modify storage myst:menu button set value {action:{type:"minecraft:run_command",command:"trigger myst.pick set $(character)"}}

# Menus can't look up names, so let a text display turn this character into plain text first.
tag @s add myst.naming
execute at @s run summon minecraft:text_display ~ ~ ~ {Tags:["myst.name_reader"],text:{selector:"@e[tag=myst.naming]"}}
tag @s remove myst.naming
data modify storage myst:menu button.label set from entity @e[type=minecraft:text_display,tag=myst.name_reader,limit=1] text
kill @e[type=minecraft:text_display,tag=myst.name_reader]
data remove storage myst:menu button.label.click_event
data remove storage myst:menu button.label.hover_event
data remove storage myst:menu button.label.insertion

data modify storage myst:menu dialog.actions append from storage myst:menu button
