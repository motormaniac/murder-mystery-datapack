# Called where a delete egg was used. Takes how close the waypoint or NPC must be, in blocks.
$tag @e[type=minecraft:marker,tag=myst.waypoint,distance=..$(reach)] add myst.deletable
$tag @e[type=minecraft:mannequin,tag=myst.npc,distance=..$(reach)] add myst.deletable
execute unless entity @e[tag=myst.deletable] run tellraw @p "Nothing to delete there"
execute as @n[tag=myst.deletable] at @s run function myst:test/walk/delete_this
tag @e remove myst.deletable
