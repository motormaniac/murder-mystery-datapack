# Called for each seat around the table, until a living player is found.
scoreboard players operation .seat buckshot += .direction buckshot.game
execute if score .seat buckshot matches 5.. run scoreboard players set .seat buckshot 1
execute if score .seat buckshot matches ..0 run scoreboard players set .seat buckshot 4
execute as @e[type=minecraft:marker,tag=buckshot.alive] if score @s buckshot.seat = .seat buckshot run tag @s add buckshot.active
execute unless entity @e[tag=buckshot.active] run function buckshot:turn/find_next
