# Called by an admin, where the first booth should go. Builds a line of booths to the east and keeps them loaded.
# Replaces any blocks in the way, so use it far from the map.
execute if entity @e[type=minecraft:marker,tag=myst.booth_spot] run return run tellraw @s "The booths are already built. Use booth/remove first to move them."
scoreboard players set .number myst 1
execute store result storage myst:booth build.spacing int 1 run scoreboard players get .booth_spacing myst.global
execute align xyz positioned ~0.5 ~ ~0.5 run function myst:booth/build_one
