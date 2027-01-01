# Called to start each round.
scoreboard players add .round buckshot.game 1
scoreboard players set .round_over buckshot.game 0
scoreboard players set .direction buckshot.game 1
scoreboard players set .pending buckshot.game 0
scoreboard players set .stealing buckshot.game 0
kill @e[tag=buckshot.item]
function buckshot:shot/rest
data modify storage buckshot:game shells set value []

# Tiebreakers follow round 3's rules.
scoreboard players operation .rules buckshot.game = .round buckshot.game
execute if score .rules buckshot.game matches 4.. run scoreboard players set .rules buckshot.game 3
execute if score .rules buckshot.game matches 1 run scoreboard players operation .max_charges buckshot.game = .charges_1 buckshot.global
execute if score .rules buckshot.game matches 2 run scoreboard players operation .max_charges buckshot.game = .charges_2 buckshot.global
execute if score .rules buckshot.game matches 3 run scoreboard players operation .max_charges buckshot.game = .charges_3 buckshot.global
execute if score .rules buckshot.game matches 1 run scoreboard players operation .items buckshot.game = .items_1 buckshot.global
execute if score .rules buckshot.game matches 2 run scoreboard players operation .items buckshot.game = .items_2 buckshot.global
execute if score .rules buckshot.game matches 3 run scoreboard players operation .items buckshot.game = .items_3 buckshot.global
execute if score .charges buckshot.setting matches 0..8 run scoreboard players operation .max_charges buckshot.game = .charges buckshot.setting
execute if score .items buckshot.setting matches 0..8 run scoreboard players operation .items buckshot.game = .items buckshot.setting

tag @e[tag=buckshot.seat_spot] remove buckshot.active
tag @e[tag=buckshot.seat_spot] remove buckshot.alive
execute as @e[type=minecraft:marker,tag=buckshot.taken] run function buckshot:round/revive
function buckshot:panel/clear

# The first player is random. Later loads carry on with the next player.
execute as @e[type=minecraft:marker,tag=buckshot.alive,sort=random,limit=1] run tag @s add buckshot.active
scoreboard players set .first_turn buckshot.game 1

title @a[tag=buckshot.player] times 5 40 10
title @a[tag=buckshot.player] subtitle {text:"Last one standing wins the round",color:"gray"}
execute if score .round buckshot.game matches ..3 run title @a[tag=buckshot.player] title [{text:"Round "},{score:{name:".round",objective:"buckshot.game"}}]
execute if score .round buckshot.game matches 4.. run title @a[tag=buckshot.player] title {text:"Tiebreaker"}
execute as @a[tag=buckshot.player] at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 1 0.6
scoreboard players operation .wait buckshot.game = .round_delay buckshot.global
data modify storage buckshot:game next set value "round/load"
