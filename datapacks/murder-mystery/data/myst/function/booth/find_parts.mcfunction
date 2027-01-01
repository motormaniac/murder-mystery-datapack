# Called as a player in a booth. Tags everything in their booth myst.here, so nothing in other booths is touched.
tag @e remove myst.here
scoreboard players operation .booth myst = @s myst.booth
execute as @e[type=minecraft:marker,tag=myst.booth_spot] if score @s myst.booth = .booth myst run tag @s add myst.here
execute as @e[tag=myst.booth_part] if score @s myst.booth = .booth myst run tag @s add myst.here
