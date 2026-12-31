# Called by an admin to make every NPC stand still again.
execute as @e[tag=myst.walker] run data merge entity @s {NoGravity:0b,immovable:1b}
tag @e remove myst.walker
