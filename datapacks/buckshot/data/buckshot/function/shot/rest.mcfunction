# Called to put the shotgun back on the table.
execute as @e[tag=buckshot.gun] at @e[type=minecraft:marker,tag=buckshot.table] run tp @s ~ ~0.86 ~ 90 0
execute unless score .playing buckshot.game matches 1 run function buckshot:shot/unsaw
execute if score .wait buckshot.game matches 1.. run return 0
execute unless data storage buckshot:game shells[0] run function buckshot:shot/unsaw
