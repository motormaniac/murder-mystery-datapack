# Called as the new marker in a block that was just placed.
tag @s add freeze.block
scoreboard players operation @s freeze.session = .session freeze.global
scoreboard players operation @s freeze.breaks_in = .block_time freeze.global
