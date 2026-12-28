# Called by a player or command block, at the block where the chest should go.

# Only build in an empty spot, so no existing block or chest is overwritten.
execute unless block ~ ~ ~ #minecraft:replaceable run return fail
setblock ~ ~ ~ minecraft:chest{CustomName:"Color Task"}
execute align xyz positioned ~0.5 ~0.5 ~0.5 summon minecraft:marker run function myst:task/color/init
