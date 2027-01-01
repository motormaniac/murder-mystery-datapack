# Called as a player whose game has ended.
function freeze:hider/release
effect clear @s minecraft:resistance
clear @s *[minecraft:custom_data~{freeze:{kit:1b}}]
team leave @s
tag @s remove freeze.player
