# Called as and at the seat of a player who uses Cigarettes. They don't work once the defibrillator is cut in round 3.
playsound minecraft:item.flintandsteel.use master @a[distance=..16] ~ ~ ~ 1 1
particle minecraft:campfire_cosy_smoke ~ ~1.6 ~ 0.1 0.1 0.1 0.01 5
execute if score .rules buckshot.game matches 3 if score @s buckshot.charges matches 0 run return run tellraw @a[tag=buckshot.player] {text:"It does nothing, because their defibrillator is cut",color:"gray"}
scoreboard players set .heal buckshot 1
function buckshot:seat/gain_charges
