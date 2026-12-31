# Called as a character whose name is needed in a menu. Leaves it in myst:menu name.
# Menus can't look up names, so let a text display turn this character into plain text first.
tag @s add myst.naming
execute at @s run summon minecraft:text_display ~ ~ ~ {Tags:["myst.name_reader"],text:{selector:"@e[tag=myst.naming]"}}
tag @s remove myst.naming
data modify storage myst:menu name set from entity @e[type=minecraft:text_display,tag=myst.name_reader,limit=1] text
kill @e[type=minecraft:text_display,tag=myst.name_reader]
data remove storage myst:menu name.click_event
data remove storage myst:menu name.hover_event
data remove storage myst:menu name.insertion
