# Called as a seat that gets the item in .type buckshot. Does nothing if its slots are full.
tag @s add buckshot.receiver
scoreboard players set .slot buckshot 0
function buckshot:item/find_slot
tag @s remove buckshot.receiver
execute if score .slot buckshot matches 9.. run return 0
function buckshot:item/look_up

# Two rows of 4, in hundredths of a block.
scoreboard players set .four buckshot 4
scoreboard players operation .column buckshot = .slot buckshot
scoreboard players remove .column buckshot 1
scoreboard players operation .row buckshot = .column buckshot
scoreboard players operation .column buckshot %= .four buckshot
scoreboard players operation .row buckshot /= .four buckshot
scoreboard players set .gap buckshot -50
scoreboard players operation .column buckshot *= .gap buckshot
scoreboard players add .column buckshot 75
scoreboard players set .gap buckshot 50
scoreboard players operation .row buckshot *= .gap buckshot
scoreboard players add .row buckshot 95
execute store result storage buckshot:item info.x double 0.01 run scoreboard players get .column buckshot
execute store result storage buckshot:item info.z double 0.01 run scoreboard players get .row buckshot
execute at @s run function buckshot:item/summon with storage buckshot:item info
scoreboard players operation @e[tag=buckshot.new_item] buckshot.seat = @s buckshot.seat
scoreboard players operation @e[tag=buckshot.new_item] buckshot.code = .code buckshot
scoreboard players operation @e[tag=buckshot.new_item] buckshot.type = .type buckshot
tag @e[tag=buckshot.new_item] remove buckshot.new_item
