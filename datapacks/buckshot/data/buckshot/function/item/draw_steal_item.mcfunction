# Called as an item that can be stolen, at the current player's seat.
tag @s remove buckshot.stealable
scoreboard players set .drawn buckshot 1
scoreboard players operation .type buckshot = @s buckshot.type
scoreboard players operation .box_type buckshot = @s buckshot.type
function buckshot:item/look_up
execute store result storage buckshot:item info.code int 1 run scoreboard players get @s buckshot.code
# Columns are 0.38 blocks apart and rows are 0.45, in hundredths of a block.
scoreboard players set .ten buckshot 10
scoreboard players operation .column buckshot = @s buckshot.code
scoreboard players operation .column buckshot %= .ten buckshot
scoreboard players set .gap buckshot -38
scoreboard players operation .column buckshot *= .gap buckshot
scoreboard players add .column buckshot 171
execute store result storage buckshot:item info.x double 0.01 run scoreboard players get .column buckshot
scoreboard players set .gap buckshot 45
scoreboard players operation .height buckshot = .row buckshot
scoreboard players operation .height buckshot *= .gap buckshot
scoreboard players add .height buckshot 125
execute store result storage buckshot:item info.y double 0.01 run scoreboard players get .height buckshot
function buckshot:item/summon_steal with storage buckshot:item info
scoreboard players set .box_type buckshot 0
