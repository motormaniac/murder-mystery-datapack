# Called after a round's winner is announced. After round 3, whoever won the most rounds wins the game, and a tie means another round.
execute if score .round buckshot.game matches ..2 run return run function buckshot:round/start
scoreboard players set .best buckshot 0
scoreboard players operation .best buckshot > @e[type=minecraft:marker,tag=buckshot.taken] buckshot.wins
execute as @e[type=minecraft:marker,tag=buckshot.taken] if score @s buckshot.wins = .best buckshot run tag @s add buckshot.winner
execute store result score .leaders buckshot if entity @e[tag=buckshot.winner]
execute if score .leaders buckshot matches 1 run return run function buckshot:game/win
tag @e[tag=buckshot.winner] remove buckshot.winner
function buckshot:round/start
