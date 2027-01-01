# Called as and at a player at the moment they place a block, once per block.
advancement revoke @s only freeze:place
execute unless score .running freeze.global matches 1 run return 0

# The game doesn't say where the block is. Kit blocks are mushroom stems that look like wool in the hand, so they can't be
# mixed up with wool in the arena. Look for one where the player is aiming, then everywhere they can reach.
scoreboard players set .found freeze 0
scoreboard players set .steps freeze 60
execute anchored eyes positioned ^ ^ ^ run function freeze:block/ray
execute if score .found freeze matches 1 run return 0
scoreboard players set .x freeze 13
execute anchored eyes positioned ^ ^ ^ align xyz positioned ~-6 ~-6 ~-6 run function freeze:block/scan_x
