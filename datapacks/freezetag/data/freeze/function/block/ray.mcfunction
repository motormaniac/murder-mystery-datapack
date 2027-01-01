# Called as a player who placed a block, at each point along where they're aiming, until their block is found.
execute if block ~ ~ ~ minecraft:mushroom_stem run return run function freeze:block/add
scoreboard players remove .steps freeze 1
execute if score .steps freeze matches 1.. positioned ^ ^ ^0.1 run function freeze:block/ray
