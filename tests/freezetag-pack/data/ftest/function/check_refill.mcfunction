# Called during the game. Gives hider B a used kit stack in one hand and wool from elsewhere in the other, then a powerup.
item replace entity @e[tag=ftest.b] weapon.mainhand with white_wool[custom_data={freeze:{kit:1b}}] 63
item replace entity @e[tag=ftest.b] weapon.offhand with white_wool 1
execute as @e[tag=ftest.b] run function freeze:kit/refill
execute as @e[tag=ftest.b] if items entity @s weapon.mainhand white_wool[count=64,custom_data~{freeze:{kit:1b}}] if items entity @s weapon.offhand white_wool[count=64,custom_data~{freeze:{kit:1b}}] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"blocks refill in both hands"}
item replace entity @e[tag=ftest.b] weapon.mainhand with wind_charge 5
execute as @e[tag=ftest.b] run function freeze:kit/refill
execute as @e[tag=ftest.b] if items entity @s weapon.mainhand wind_charge[count=5] run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"powerups don't refill"}
