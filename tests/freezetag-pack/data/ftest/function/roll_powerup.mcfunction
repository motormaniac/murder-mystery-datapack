# Called over and over, to put random powerups in hider B's hand and count each kind.
function freeze:powerup/roll {fuse:10}
function ftest:hold_powerup with storage freeze:powerup
execute as @e[tag=ftest.b] if items entity @s weapon.mainhand wind_charge[count=1,custom_data~{freeze:{powerup:1b}}] run scoreboard players add .wind ftest 1
execute as @e[tag=ftest.b] if items entity @s weapon.mainhand creeper_spawn_egg[count=1,custom_data~{freeze:{powerup:1b}}] run scoreboard players add .egg ftest 1
execute as @e[tag=ftest.b] if items entity @s weapon.mainhand creeper_spawn_egg run data modify storage ftest:egg data set from entity @s equipment.mainhand.components."minecraft:entity_data"
scoreboard players remove .rolls ftest 1
execute if score .rolls ftest matches 1.. run function ftest:roll_powerup
