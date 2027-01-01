# Called as a player who placed a block, at each block in reach, until their block is found.
execute if block ~ ~ ~ minecraft:mushroom_stem run return run function freeze:block/add
scoreboard players remove .z freeze 1
execute if score .z freeze matches 1.. positioned ~ ~ ~1 run function freeze:block/scan_z
