# Called at the center of the table when a live shell is fired at the seat tagged buckshot.aimed.
playsound minecraft:entity.generic.explode master @a[distance=..24] ~ ~ ~ 1 1.6
particle minecraft:large_smoke ~ ~1.35 ~ 0.2 0.1 0.2 0.05 15
tellraw @a[tag=buckshot.player] {text:"BANG! It was live.",color:"red",bold:true}
execute as @e[tag=buckshot.aimed,tag=buckshot.alive] at @s run function buckshot:seat/lose_charges
