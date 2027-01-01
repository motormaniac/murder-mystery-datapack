# Called during the game. Rolls 60 powerups, which should include every kind.
scoreboard players set .rolls ftest 60
scoreboard players set .wind ftest 0
scoreboard players set .pearl ftest 0
scoreboard players set .egg ftest 0
function ftest:roll_powerup
scoreboard players operation .n ftest = .wind ftest
scoreboard players operation .n ftest += .pearl ftest
scoreboard players operation .n ftest += .egg ftest
execute if score .n ftest matches 60 if score .wind ftest matches 1.. if score .pearl ftest matches 1.. if score .egg ftest matches 1.. run scoreboard players set .ok ftest 1
function ftest:pass_if {name:"powerups are 1 random wind charge, ender pearl or creeper egg"}
# Spawn what the egg would.
execute positioned 5 180 5 run function ftest:hatch with storage ftest:egg
