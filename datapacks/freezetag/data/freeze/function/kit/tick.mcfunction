# Called as each player in the game, every tick. Keeps them stocked with blocks, wind charges, end crystals and TNT.
# Clearing 0 items only counts them, including the ones on the cursor.
execute store result score .blocks freeze run clear @s minecraft:white_wool[minecraft:custom_data~{freeze:{kit:1b}}] 0
execute if score .blocks freeze matches 0 run give @s minecraft:white_wool[minecraft:custom_data={freeze:{kit:1b}}] 64
execute store result score .charges freeze run clear @s minecraft:wind_charge[minecraft:custom_data~{freeze:{kit:1b}}] 0
execute if score .charges freeze matches 0 run give @s minecraft:wind_charge[minecraft:custom_data={freeze:{kit:1b}}] 64
execute store result score .crystals freeze run clear @s minecraft:end_crystal[minecraft:custom_data~{freeze:{kit:1b}}] 0
execute if score .crystals freeze matches 0 run give @s minecraft:end_crystal[minecraft:custom_data={freeze:{kit:1b}}] 64
execute store result score .tnt freeze run clear @s minecraft:tnt[minecraft:custom_data~{freeze:{kit:1b}}] 0
execute if score .tnt freeze matches 0 run give @s minecraft:tnt[minecraft:custom_data={freeze:{kit:1b}}] 64
function freeze:kit/refill
