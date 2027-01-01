# Called as each player when it's time for a powerup. Picks a random item for them.
# Takes how long the fuse of a creeper is. The creepers are charged, and already lit when they spawn.
execute store result score .pick freeze run random value 1..2
execute if score .pick freeze matches 1 run data modify storage freeze:powerup item set value 'minecraft:wind_charge[minecraft:custom_data={freeze:{powerup:1b}}]'
$execute if score .pick freeze matches 2 run data modify storage freeze:powerup item set value 'minecraft:creeper_spawn_egg[minecraft:custom_data={freeze:{powerup:1b}},minecraft:entity_data={id:"minecraft:creeper",powered:1b,ignited:1b,Fuse:$(fuse)s}]'
