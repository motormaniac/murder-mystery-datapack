# Called by a player who wants a table. Puts it 4 blocks in front of them. It needs a flat 7 by 7 area, and doesn't change any blocks.
function buckshot:remove
scoreboard players add .build buckshot.game 1
execute rotated ~ 0 positioned ^ ^ ^4 align xyz positioned ~0.5 ~ ~0.5 run function buckshot:build_here
