# Called as a seat, for each slot until an empty one is found. Stops at 9 if they're full.
scoreboard players add .slot buckshot 1
execute if score .slot buckshot matches 9.. run return 0
scoreboard players operation .code buckshot = @s buckshot.seat
scoreboard players set .ten buckshot 10
scoreboard players operation .code buckshot *= .ten buckshot
scoreboard players operation .code buckshot += .slot buckshot
scoreboard players set .full buckshot 0
execute as @e[type=minecraft:item_display,tag=buckshot.item] if score @s buckshot.code = .code buckshot run scoreboard players set .full buckshot 1
execute if score .full buckshot matches 1 run function buckshot:item/find_slot
