# Called as a player who placed a block, at each y position in reach, until their block is found.
scoreboard players set .z freeze 13
function freeze:block/scan_z
execute if score .found freeze matches 1 run return 0
scoreboard players remove .y freeze 1
execute if score .y freeze matches 1.. positioned ~ ~1 ~ run function freeze:block/scan_y
