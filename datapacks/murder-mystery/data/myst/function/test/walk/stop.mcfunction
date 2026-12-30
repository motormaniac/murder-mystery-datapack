# Called by an admin to make every NPC stand still again.
execute as @e[tag=myst.walker] run data modify entity @s NoGravity set value 0b
tag @e remove myst.walker
