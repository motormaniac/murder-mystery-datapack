# Called as each player in the game, every tick. Keeps them stocked with blocks.
# The blocks look like wool, and become wool when placed. Clearing 0 items only counts them, including the ones on the cursor.
execute store result score .blocks freeze run clear @s minecraft:mushroom_stem[minecraft:custom_data~{freeze:{kit:1b}}] 0
execute if score .blocks freeze matches 0 run give @s minecraft:mushroom_stem[minecraft:custom_data={freeze:{kit:1b}},minecraft:item_model="minecraft:white_wool",minecraft:item_name={translate:"block.minecraft.white_wool"}] 64
function freeze:kit/refill
