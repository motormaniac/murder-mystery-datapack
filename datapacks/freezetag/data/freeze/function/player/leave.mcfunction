# Called as a player whose game has ended.
function freeze:hider/release
effect clear @s minecraft:resistance
effect clear @s minecraft:night_vision
effect clear @s minecraft:saturation
effect clear @s minecraft:invisibility
clear @s *[minecraft:custom_data~{freeze:{kit:1b}}]
clear @s *[minecraft:custom_data~{freeze:{powerup:1b}}]
team leave @s
tag @s remove freeze.player
