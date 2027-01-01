# Called when a seated player clicks Start.
execute if score .playing buckshot.game matches 1 run return 0
execute store result score .players buckshot if entity @e[type=minecraft:marker,tag=buckshot.taken]
execute if score .players buckshot matches ..1 run return 0
scoreboard players set .playing buckshot.game 1
scoreboard players set .round buckshot.game 0
scoreboard players set @e[tag=buckshot.seat_spot] buckshot.wins 0
function buckshot:round/start
