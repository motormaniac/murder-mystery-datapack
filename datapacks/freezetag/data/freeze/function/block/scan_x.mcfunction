# Called as a player who placed a block, at each x position in reach, until their block is found.
scoreboard players set .y freeze 13
function freeze:block/scan_y
execute if score .found freeze matches 1 run return 0
scoreboard players remove .x freeze 1
execute if score .x freeze matches 1.. positioned ~1 ~ ~ run function freeze:block/scan_x
