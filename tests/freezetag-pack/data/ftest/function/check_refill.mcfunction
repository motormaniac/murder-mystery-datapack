# Called during the game. Gives hider B used up kit items, and other items that shouldn't be refilled.
item replace entity @e[tag=ftest.b] weapon.mainhand with white_wool[custom_data={freeze:{kit:1b}}] 1
item replace entity @e[tag=ftest.b] weapon.offhand with wind_charge[custom_data={freeze:{kit:1b}}] 63
execute as @e[tag=ftest.b] run function freeze:kit/refill
execute as @e[tag=ftest.b] if items entity @s weapon.mainhand white_wool[count=64] if items entity @s weapon.offhand wind_charge[count=64] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"kit items in both hands refill"}
item replace entity @e[tag=ftest.b] weapon.mainhand with white_wool 5
execute as @e[tag=ftest.b] run function freeze:kit/refill
execute as @e[tag=ftest.b] if items entity @s weapon.mainhand white_wool[count=5] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"other items don't refill"}
