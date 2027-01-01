# Called as and at the marker in each placed block, every tick.
# Stop if a player or an explosion already broke it.
execute unless block ~ ~ ~ #freeze:timed run return run kill @s
scoreboard players remove @s freeze.breaks_in 1
execute if score @s freeze.breaks_in = .block_yellow freeze.global run setblock ~ ~ ~ minecraft:yellow_wool
execute if score @s freeze.breaks_in = .block_red freeze.global run setblock ~ ~ ~ minecraft:red_wool
execute if score @s freeze.breaks_in matches ..0 run function freeze:block/break
