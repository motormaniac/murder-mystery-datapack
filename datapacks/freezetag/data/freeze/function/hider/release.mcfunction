# Called as a player who should be able to move again. Does nothing if they aren't frozen.
execute unless entity @s[tag=freeze.frozen] run return 0
tag @s remove freeze.frozen
effect clear @s minecraft:slowness
attribute @s minecraft:jump_strength modifier remove freeze:frozen
attribute @s minecraft:knockback_resistance modifier remove freeze:frozen
attribute @s minecraft:explosion_knockback_resistance modifier remove freeze:frozen
